From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unityhub: no more splashscreen (regression) and no .desktop file
Date: Sun, 30 May 2021 14:54:52 +0000
Message-ID: <124967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124967
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since my last upgrade (from unstable 5ff6700bb82 to unstable 83d907fd760) unityhub does not display a splashscreen anymore when starting a project, the image is not found:

![image](https://user-images.githubusercontent.com/2164118/120104469-d59a3980-c154-11eb-881e-445aab54025d.png)

Before, a nice picture was displayed. Also, unityhub does not have any .desktop file, meaning that I need to start it from command line directly. Note that unityhub still works even without this.

**To Reproduce**
Steps to reproduce the behavior:
1. Install unityhub, and run it (via command line since there is no .desktop)
2. Start a project
3. While loading the project no splash screen is displayed

**Notify maintainers**

@tesq0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124967
