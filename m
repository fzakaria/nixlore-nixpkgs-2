From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: simplify pkgs.stdenv.lib -> pkgs.lib
Date: Sun, 10 Jan 2021 19:11:57 +0000
Message-ID: <108970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108970
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/pull/108834

I chose the special `pkgs.stdenv.lib` case, because there should be no issues with `lib` not being in scope.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108970
base-commit: f41dc35387a9b945eb3c50edadcfe07748ff22cb
