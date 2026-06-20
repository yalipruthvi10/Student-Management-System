-- Student Management System
CREATE DATABASE IF NOT EXISTS StudentManagementSystem;
USE StudentManagementSystem;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(101,'Rahul','CSE','rahul@gmail.com','9876543210'),
(102,'Priya','ECE','priya@gmail.com','9876543211'),
(103,'Amit','ME','amit@gmail.com','9876543212'),
(104,'Sneha','EEE','sneha@gmail.com','9876543213');

INSERT INTO Courses VALUES
(1,'Database Management Systems',4),
(2,'Operating Systems',3),
(3,'Computer Networks',3);

INSERT INTO Enrollments VALUES
(1,101,1,85,'A'),
(2,102,1,90,'A'),
(3,103,2,78,'B'),
(4,104,3,88,'A'),
(5,101,2,80,'A');

SELECT * FROM Students;

UPDATE Students
SET phone='9999999999'
WHERE student_id=101;

DELETE FROM Students
WHERE student_id=104;

SELECT s.student_name,c.course_name,e.marks,e.grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id=e.student_id
INNER JOIN Courses c ON e.course_id=c.course_id;

SELECT COUNT(*) AS Total_Students FROM Students;
SELECT AVG(marks) AS Average_Marks FROM Enrollments;
SELECT MAX(marks) AS Highest_Marks FROM Enrollments;
SELECT MIN(marks) AS Lowest_Marks FROM Enrollments;

SELECT c.course_name,AVG(e.marks) AS Average_Marks
FROM Courses c
JOIN Enrollments e ON c.course_id=e.course_id
GROUP BY c.course_name;

SELECT * FROM Students
ORDER BY student_name ASC;
