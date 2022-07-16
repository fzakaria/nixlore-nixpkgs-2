From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sat, 16 Jul 2022 21:05:37 +0000
Message-ID: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR hopefully paves the way for a libxcrypt migration.

For that we disable crypt suppor in glibc and find out what packages break.
On these packages we add libxcrypt and things should build again.

Ideally we can achieve a shorter path to libxcrypt than drawn up in #112371.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181764
base-commit: 3e675d06f5f236e84a90ccd4d993d1784d043b4f
