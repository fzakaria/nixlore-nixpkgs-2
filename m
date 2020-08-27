From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: spicetify-cli
Date: Thu, 27 Aug 2020 00:38:27 +0000
Message-ID: <96419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96419
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

** spicetify-cli

Allows users to change css, javascript used by the proprietary spotify client

**Metadata**

* Project page:  https://github.com/khanhas/spicetify-cli
* License: gpl3
* Platforms: linux & darwin

spicetify-cli works by making changes to software distributed in the spotify client (css/javascipt).  I'm imaging support for this program in nixpkgs would look somewhat like spicetify-cli's [flatpak](https://github.com/khanhas/spicetify-cli/wiki/Installation#spotify-installed-from-flatpak) support where users would have to tell spicetify-cli where the spotify client files are located. Course this would break as spotify is updated, but that might be a good first step.

Happy to take a swing at this. Is there an existing package that does something similar?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96419
