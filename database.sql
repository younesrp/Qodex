
CREATE TABLE Utilisateurs (
    id_utilisateur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    motdepasse VARCHAR(255) NOT NULL,
    role ENUM('enseignant', 'etudiant') NOT NULL,
    date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_role (role),
    INDEX idx_email (email)
);

CREATE TABLE Categories (
    id_categorie INT PRIMARY KEY AUTO_INCREMENT,
    nom_categorie VARCHAR(100) UNIQUE NOT NULL,
    INDEX idx_nom_categorie (nom_categorie)
);

CREATE TABLE Quiz (
    id_quiz INT PRIMARY KEY AUTO_INCREMENT,
    titre_quiz VARCHAR(255) NOT NULL,
    description TEXT,
    id_categorie INT NOT NULL,
    id_enseignant INT NOT NULL,
    duree_minutes INT NOT NULL CHECK (duree_minutes > 0),
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_categorie) REFERENCES Categories(id_categorie),
    FOREIGN KEY (id_enseignant) REFERENCES Utilisateurs(id_utilisateur),
    INDEX idx_enseignant (id_enseignant),
    INDEX idx_categorie (id_categorie),
    INDEX idx_date_creation (date_creation)
);

CREATE TABLE Questions (
    id_question INT PRIMARY KEY AUTO_INCREMENT,
    texte_question TEXT NOT NULL,
    reponse_correcte TEXT NOT NULL,
    points INT NOT NULL CHECK (points >= 0),
    id_quiz INT NOT NULL,
    ordre_question INT DEFAULT 0,
    FOREIGN KEY (id_quiz) REFERENCES Quiz(id_quiz) ON DELETE CASCADE,
    INDEX idx_quiz (id_quiz),
    INDEX idx_points (points)
);
CREATE TABLE Resultats (
    id_resultat INT PRIMARY KEY AUTO_INCREMENT,
    score DECIMAL(5,2) NOT NULL CHECK (score >= 0 AND score <= 100),
    date_passage DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_etudiant INT NOT NULL,
    id_quiz INT NOT NULL,
    temps_passe_minutes INT,
    FOREIGN KEY (id_etudiant) REFERENCES Utilisateurs(id_utilisateur),
    FOREIGN KEY (id_quiz) REFERENCES Quiz(id_quiz),
    UNIQUE KEY unique_passage (id_etudiant, id_quiz), -- Un étudiant ne peut passer un quiz qu'une fois
    INDEX idx_etudiant (id_etudiant),
    INDEX idx_quiz (id_quiz),
    INDEX idx_score (score),
    INDEX idx_date_passage (date_passage)
);
INSERT INTO Utilisateurs (nom, email, motdepasse, role) VALUES
('Professeur khalil', 'sartin@email.com', SHA2('motdepasse1', 256), 'enseignant'),
('Docteur lotfi', 'lotfi@email.com', SHA2('motdepasse2', 256), 'enseignant'),
('Étudiant Said', 'said@email.com', SHA2('motdepasse3', 256), 'etudiant'),
('Étudiant sarlos', 'carl@email.com', SHA2('motdepasse4', 256), 'etudiant'),
('Étudiant Salos', 'solas@email.com', SHA2('motdepasse5', 256), 'etudiant'),
('Professeur mAlik', 'malik@email.com', SHA2('motdepasse6', 256), 'enseignant');
INSERT INTO Categories (nom_categorie) VALUES
('Mathématiques'),
('Histoire'),
('Informatique'),
('Sciences'),
('Langues');
INSERT INTO Quiz (titre_quiz, description, id_categorie, id_enseignant, duree_minutes) VALUES
('Algèbre linéaire', 'Introduction aux matrices et vecteurs', 1, 1, 60),
('Histoire de France', 'De la Révolution à la Vème République', 2, 2, 45),
('Bases de SQL', 'Requêtes SELECT, INSERT, UPDATE', 3, 1, 30),
('Chimie organique', 'Molécules et réactions chimiques', 4, 6, 90),
('Anglais des affaires', 'Vocabulaire professionnel', 5, 2, 40),
('Python avancé', 'Programmation orientée objet', 3, 1, 75),
('Géométrie euclidienne', 'Théorèmes de Pythagore et Thalès', 1, 6, 50);
INSERT INTO Questions (texte_question, reponse_correcte, points, id_quiz) VALUES
('Quelle est la formule du théorème de Pythagore?', 'a² + b² = c²', 10, 1),
('Quelle est la dérivée de x²?', '2x', 5, 1),
('En quelle année a eu lieu la Révolution française?', '1789', 8, 2),
('Qui était le roi de France en 1789?', 'Louis XVI', 7, 2),
('Quelle commande SQL sélectionne toutes les colonnes?', 'SELECT *', 10, 3),
('Comment trier les résultats en SQL?', 'ORDER BY', 6, 3),
('Quel est le symbole chimique de l or?', 'Au', 3, 4),
('Combien de molécules dans une mole?', '6.022 x 10^23', 12, 4),
('Comment dit-on "bonjour" en anglais?', 'Hello', 2, 5),
('Quelle est la traduction de "réunion"?', 'Meeting', 4, 5),
('Comment déclarer une classe en Python?', 'class NomClasse:', 15, 6),
('Qu est-ce que l héritage en POO?', 'Une classe qui en étend une autre', 10, 6);
INSERT INTO Resultats (score, date_passage, id_etudiant, id_quiz, temps_passe_minutes) VALUES
(85.5, '2024-01-15 10:30:00', 3, 1, 55),
(92.0, '2024-01-16 14:20:00', 4, 1, 50),
(78.3, '2024-01-17 09:15:00', 3, 2, 40),
(45.2, '2024-01-18 16:45:00', 5, 2, 42),
(95.0, '2024-01-19 11:00:00', 4, 3, 28),
(88.7, '2024-01-20 13:30:00', 3, 3, 29),
(67.8, '2024-01-21 15:20:00', 5, 4, 85),
(73.4, '2024-01-22 10:10:00', 4, 5, 38),
(91.2, '2024-01-23 14:45:00', 3, 6, 70),
(82.5, '2024-01-24 09:30:00', 5, 6, 72);

UPDATE Quiz SET duree_minutes = 65 WHERE id_quiz = 1;

SELECT * FROM Utilisateurs;

SELECT nom, email FROM Utilisateurs;

SELECT * FROM Quiz;

SELECT titre_quiz FROM Quiz;

SELECT * FROM Utilisateurs WHERE role = 'enseignant';

SELECT * FROM Utilisateurs WHERE role = 'etudiant';

SELECT * FROM Quiz WHERE duree_minutes > 30;

SELECT * FROM Quiz WHERE duree_minutes <= 45;

SELECT * FROM Questions WHERE points > 5;

SELECT * FROM Quiz WHERE duree_minutes BETWEEN 20 AND 40;

SELECT * FROM Resultats WHERE score >= 60;

SELECT * FROM Resultats WHERE score < 50;

SELECT * FROM Questions WHERE points BETWEEN 5 AND 15;

SELECT * FROM Quiz WHERE id_enseignant = 1;

SELECT * FROM Quiz ORDER BY duree_minutes ASC;

SELECT * FROM Resultats ORDER BY score DESC;

SELECT * FROM Resultats ORDER BY score DESC LIMIT 5;

SELECT * FROM Questions ORDER BY points ASC;

SELECT * FROM Resultats ORDER BY date_passage DESC LIMIT 3;

SELECT q.titre_quiz, c.nom_categorie 
FROM Quiz q 
JOIN Categories c ON q.id_categorie = c.id_categorie;