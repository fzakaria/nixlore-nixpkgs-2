From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: convert single R package DESCRIPTION into a nix derivation
Date: Wed, 19 Jan 2022 22:53:27 +0000
Message-ID: <155752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155752
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


pkgs/development/r-modules/generate-r-packages.R can generate R packages from a preset list of packages.
I would like to convert a single R package (closed source) into a nix derivation. 
I dont think the previous script does it, could it be changed to do that ? For instance by passing the path to a package or a local list that contains such paths ?

It's a single package so it can be done manually but I would rather automate it to avoid adjusting it on the next update.

ccing the 2 latest committers @jbedo @TikhonJelvis since I dont know R. 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155752
