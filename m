From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] backgroundremover: init at 0.2.1
Date: Sun, 14 May 2023 23:07:39 +0000
Message-ID: <231950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950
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
  - [X] x86_64-darwin
  - [X] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

edit: Please note this pull request supersedes https://github.com/NixOS/nixpkgs/pull/231295

Closes https://github.com/NixOS/nixpkgs/issues/230522

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231950
base-commit: 2e7efc14f29d4f67eb479349ba2d8e4f6ec4f11f
