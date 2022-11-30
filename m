From: "koluacik" <koluacik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zathura: 0.4.9 -> 0.5.2
Date: Wed, 30 Nov 2022 13:25:59 +0000
Message-ID: <203749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203749
X-GitHub-Login: koluacik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pwmt.org/projects/zathura/changelog/0.5.2/index.html Zathura plugins are updated to the latest versions as well.

###### Description of changes

- zathura: 0.4.9 -> 0.5.2
`-Dmagic=enabled` is removed since it is now a required dependency. (https://git.pwmt.org/pwmt/zathura/-/commit/57f0d79e25e323e06591f1ae55155082b59efb4f)

- zathura-cb: 0.1.8 -> 0.1.10
- zathura-pdf-mupdf: 0.3.8 -> 0.4.0
The patch is removed because the builder complains about the patch being already applied.
This version is required for the new text selection feature. (https://pwmt.org/projects/zathura-pdf-mupdf/changelog/0.4.0/index.html)
- zathura-pdf-poppler: 0.3.0 -> 0.3.1
This version is required for the new text selection feature. (https://pwmt.org/projects/zathura-pdf-poppler/changelog/0.3.1/index.html)
- zathura-ps: 0.2.6 -> 0.2.7

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

ping:
@aforemny
@dmadisetti
@nagy
@veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203749
base-commit: 365c6518f48f813a612213d9f342aee3827b3b67
