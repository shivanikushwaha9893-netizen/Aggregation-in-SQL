USE world;

-- Q1
SELECT CountryCode, COUNT(*) AS city_count 
FROM city 
GROUP BY CountryCode;

-- Q2
SELECT Continent 
FROM country 
GROUP BY Continent 
HAVING COUNT(*) > 30;

-- Q3
SELECT Region 
FROM country 
GROUP BY Region 
HAVING SUM(Population) > 200000000;

-- Q4
SELECT Continent, AVG(Population) AS avg_population 
FROM country 
GROUP BY Continent 
ORDER BY avg_population DESC;

-- Q5
SELECT Continent, COUNT(*) AS total_countries
FROM country
GROUP BY Continent;

-- Q6
SELECT Continent, MAX(Population) AS max_pop, MIN(Population) AS min_pop 
FROM country 
GROUP BY Continent;

-- Q7
SELECT co.Name 
FROM country co 
JOIN city ci ON co.Code = ci.CountryCode 
GROUP BY co.Name 
ORDER BY AVG(ci.Population) DESC 
LIMIT 1;

-- Q8
SELECT co.Continent 
FROM country co 
JOIN city ci ON co.Code = ci.CountryCode 
GROUP BY co.Continent 
HAVING AVG(ci.Population) > 200000;

-- Q9 (Adjusted)
SELECT Continent, SUM(Population) AS total_pop, AVG(Population) AS avg_pop
FROM country 
GROUP BY Continent 
ORDER BY avg_pop DESC;

-- Q10 (Adjusted)
SELECT Continent, AVG(Population) AS avg_pop
FROM country 
GROUP BY Continent 
HAVING SUM(Population) > 200000000
ORDER BY avg_pop DESC
LIMIT 3;