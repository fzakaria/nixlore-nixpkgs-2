From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qmplay2: rename libgme to game-music-emu
Date: Thu, 01 Sep 2022 17:57:45 +0000
Message-ID: <189319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189319
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qmplay2: rename libgme to game-music-emu


```
error: Function called without required argument "libgme" at /home/intj/.cache/nixpkgs-review/pr-189290-2/nixpkgs/pkgs/applications/video/qmplay2/default.nix:11, did you mean "libgee", "libime" or "lib3mf"?
(use '--show-trace' to show detailed location information)
```


```
~/nixpkgs/pkgs/top-level (master) $ rg libgme
aliases.nix
720:  libgme = game-music-emu; # Added 2022-07-20
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189319
base-commit: dc47970fbe00b148b77ed4a885389b53892d0d3c
