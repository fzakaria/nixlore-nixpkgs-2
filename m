From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] init backgroundremover at 0.2.1
Date: Thu, 11 May 2023 13:52:43 +0000
Message-ID: <231295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231295
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This change set implements the backgroundremover python package and requisite dependencies that do not currently exist within nixpkgs.
Backgroundremover is a package to remove backgrounds from images and video and the homepage can be found [here](https://github.com/nadermx/backgroundremover)

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` run on x86-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages added:

- python3.10-backgroundremover
- python3.10-commandlines
- python3.10-hsh
- python3.10-PyMatting
- python3.11-commandlines
- python3.11-hsh

12 packages built:

- python310Packages.backgroundremover
- python310Packages.backgroundremover.dist
- python310Packages.commandlines
- python310Packages.commandlines.dist
- python310Packages.hsh
- python310Packages.hsh.dist
- python310Packages.pymatting
- python310Packages.pymatting.dist
- python311Packages.commandlines
- python311Packages.commandlines.dist
- python311Packages.hsh
- python311Packages.hsh.dist

Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review) - note this is under remote builders

6 packages added:

- python3.10-backgroundremover
- python3.10-commandlines
- python3.10-hsh
- python3.10-PyMatting
- python3.11-commandlines
- python3.11-hsh

12 packages built:

- python310Packages.backgroundremover
- python310Packages.backgroundremover.dist
- python310Packages.commandlines
- python310Packages.commandlines.dist
- python310Packages.hsh
- python310Packages.hsh.dist
- python310Packages.pymatting
- python310Packages.pymatting.dist
- python311Packages.commandlines
- python311Packages.commandlines.dist
- python311Packages.hsh
- python311Packages.hsh.dist

Will add nixpkgs-review outputs from aarch64 and x86_64 darwin as soon as I can

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231295
base-commit: f212785e1edeecaa6892dfeadd2493a9c9a3f17b
