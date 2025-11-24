-- Explortory Data Analysis

SELECT *
FROM layoffs_staging3;

-- menampilkan max total laid off dan max percentage laid off
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging3;

-- menampilkan percentage laid off yang nilainya 1
SELECT *
FROM layoffs_staging3
WHERE  percentage_laid_off = 1
ORDER BY funds_raised DESC NULLS LAST;

SELECT company, SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY company
ORDER BY 2 DESC NULLS LAST;

SELECT MIN(layoff_date), MAX(layoff_date)
FROM layoffs_staging3;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY country
ORDER BY 2 DESC NULLS LAST;


SELECT *
FROM layoffs_staging3;

-- menampilkan total layoff by year

SELECT EXTRACT(YEAR FROM layoff_date), SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY EXTRACT(YEAR FROM layoff_date)
ORDER BY 1 DESC NULLS LAST;


SELECT stage, SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY stage
ORDER BY 2 DESC NULLS LAST;


-- rolling sum by month

SELECT SUBSTRING(layoff_date::text,1,7) AS bulan, SUM(total_laid_off)
FROM layoffs_staging3
WHERE SUBSTRING(layoff_date::text,1,7) IS NOT NULL
GROUP BY bulan
ORDER BY 1 ASC ;

--CTEs
-- menampilkan rolling total by bulan menggunakan CTEs

WITH Rolling_total as (
SELECT SUBSTRING(layoff_date::text,1,7) AS bulan, SUM(total_laid_off) as total_off
FROM layoffs_staging3
WHERE SUBSTRING(layoff_date::text,1,7) IS NOT NULL
GROUP BY bulan
ORDER BY 1 ASC 

)
SELECT bulan,total_off, SUM(total_off) OVER(ORDER BY bulan) as rolling_total
FROM Rolling_total;




SELECT company, SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY company
ORDER BY 2 DESC NULLS LAST;

-- Menampilkan grouping company and year by total layoff 

SELECT company,EXTRACT(YEAR FROM layoff_date), SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY company, EXTRACT(YEAR FROM layoff_date)
ORDER BY 3 DESC NULLS LAST;

-- CTEs

-- menampilkan TOP 5 COMPANY BY YEAR WITH CTEs

WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company,EXTRACT(YEAR FROM layoff_date), SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY company, EXTRACT(YEAR FROM lsayoff_date)

), Company_Year_Rank AS 
(
SELECT *, 
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC ) AS ranking
FROM Company_Year
WHERE total_laid_off IS NOT NULL AND total_laid_off <> 0 AND years IS NOT NULL

ORDER BY ranking ASC

)
SELECT * 
FROM Company_Year_Rank
WHERE ranking <=5 
;



-- membuat TABLE UNTUK MENAMPUNG TOP 5 COMPANY BY YEAR WITH CTEs

CREATE TABLE  top5_company_per_year AS
WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company,EXTRACT(YEAR FROM layoff_date), SUM(total_laid_off)
FROM layoffs_staging3
GROUP BY company, EXTRACT(YEAR FROM layoff_date)

), Company_Year_Rank AS 
(
SELECT *, 
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC ) AS ranking
FROM Company_Year
WHERE total_laid_off IS NOT NULL AND total_laid_off <> 0 AND years IS NOT NULL

ORDER BY ranking ASC

)
SELECT * 
FROM Company_Year_Rank
WHERE ranking <=5 
;


















