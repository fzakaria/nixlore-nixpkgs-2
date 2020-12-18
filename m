From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rofi: Add option to symlink dmenu
Date: Fri, 18 Dec 2020 11:05:40 +0000
Message-ID: <107146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107146
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rofi has the ability to handle input from scripts designed for `dmenu`. As per the documentation, all it's needed to get this working is a symlink:

> If argv[0] (calling command) is dmenu, rofi will start in dmenu mode. This way it can be used as a drop-in replacement for dmenu. just copy or symlink rofi to dmenu in $PATH.

I'm adding this ability to the Rofi derivation by adding the `symlink-dmenu` bool argument

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107146
base-commit: d379a060679a88deab26fed609a13ec357196594
