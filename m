From: "fuzzypixelz" <fuzzypixelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM auto screen-locking in installer.
Date: Mon, 30 Nov 2020 22:12:20 +0000
Message-ID: <105504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105504
X-GitHub-Login: fuzzypixelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The gdm in the NixOS installer locks the screen by default, and it's impossible to log back into the session because the nixos user's password is empty.

**To Reproduce**
Steps to reproduce the behavior:
1. Boot into the NixOS installer.
2. Wait until the screen auto-locks or lock it manually

**Expected behavior**
Either disabling the automatic locking by default, or using a different nixos password that can be used in gdm, "nixos" for example.

**Additional context**
I had to open a second tty to change the nixos user's password.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105504
