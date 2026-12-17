@echo off
rem Starts the local Python server for the AI & Healthcare website,
rem then opens the site in your default browser.
rem Close the "AI HealthCare Server" window to stop the server.

cd /d "%~dp0"

start "AI HealthCare Server" cmd /k "python -m http.server 8080"

rem Give the server a moment to come up
timeout /t 3 /nobreak >nul

start "" "http://localhost:8080/index%%20(1).html"
