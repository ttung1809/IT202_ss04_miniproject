CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
    instructor_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id VARCHAR(10),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id) ON DELETE SET NULL
);

CREATE TABLE Enrollment (
    enroll_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enroll_date DATE NOT NULL,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Course(course_id) ON DELETE CASCADE
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    enroll_id INT NOT NULL UNIQUE,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    FOREIGN KEY (enroll_id) REFERENCES Enrollment(enroll_id) ON DELETE CASCADE
);

INSERT INTO Student VALUES
('S001','Nguyen Van A','2002-01-01','a@gmail.com'),
('S002','Tran Thi B','2002-02-02','b@gmail.com'),
('S003','Le Van C','2002-03-03','c@gmail.com'),
('S004','Pham Thi D','2002-04-04','d@gmail.com'),
('S005','Hoang Van E','2002-05-05','e@gmail.com');

INSERT INTO Instructor VALUES
('T001','Nguyen Van T1','t1@gmail.com'),
('T002','Tran Van T2','t2@gmail.com'),
('T003','Le Van T3','t3@gmail.com'),
('T004','Pham Van T4','t4@gmail.com'),
('T005','Hoang Van T5','t5@gmail.com');

INSERT INTO Course VALUES
('C001','SQL Basics','Intro SQL',20,'T001'),
('C002','Web Dev','HTML CSS JS',25,'T002'),
('C003','Java Core','OOP Java',30,'T003'),
('C004','Python','Python cơ bản',20,'T004'),
('C005','Data Structure','DSA',35,'T005');

INSERT INTO Enrollment (student_id,course_id,enroll_date) VALUES
('S001','C001','2024-01-01'),
('S001','C002','2024-01-02'),
('S002','C001','2024-01-03'),
('S003','C003','2024-01-04'),
('S004','C004','2024-01-05'),
('S005','C005','2024-01-06');

INSERT INTO Result (enroll_id,midterm_score,final_score) VALUES
(1,7.5,8.0),
(2,6.0,7.0),
(3,8.5,9.0),
(4,5.5,6.5),
(5,9.0,9.5),
(6,7.0,7.5);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 'S001';

UPDATE Course
SET description = 'Updated description'
WHERE course_id = 'C001';

UPDATE Result
SET final_score = 9.5
WHERE enroll_id = 1;

DELETE FROM Result
WHERE enroll_id = 2;

DELETE FROM Enrollment
WHERE enroll_id = 2;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;