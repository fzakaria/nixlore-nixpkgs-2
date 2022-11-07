From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove Electron<18
Date: Mon, 07 Nov 2022 00:30:44 +0000
Message-ID: <199939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199939
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron is a security-critical component for several desktop applications and we shouldn't be keeping EOL versions around.

Please remove all versions older than 18 if possible. The latest version is 21.

> The latest three stable major versions are currently supported. Only the latest minor release in each major version is supported. A new major stable version is released every 8 weeks.

via https://endoflife.date/electron

cc @TredwellGit @lovesegfault @teutat3s @andersk @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199939
