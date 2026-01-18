
CREATE TABLE student_grades (
    id INT,
    student_name TEXT,
    subject TEXT,
    marks INT
);

INSERT INTO student_grades (id, student_name, subject, marks) VALUES
(1, 'Alice', 'Math', 85),
(2, 'Bob', 'Math', 55),
(3, 'Alice', 'Science', 90),
(4, 'Bob', 'Science', 65),
(5, 'Charlie', 'Math', 70),
(6, 'Charlie', 'Science', 75),
(7, 'Alice', 'History', 80),
(8, 'Bob', 'History', 50),
(9, 'Charlie', 'History', 60);

SELECT * FROM student_grades;

SELECT 
    student_name, 
    COUNT(subject) AS total_tests,
    SUM(marks) AS total_score, 
    AVG(marks) AS average_marks
FROM student_grades
GROUP BY student_name
HAVING average_marks > 60
ORDER BY average_marks DESC;
