From: "yoav-lavi" <yoav-lavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] vscode-extensions: bumps
Date: Wed, 02 Aug 2023 17:28:25 +0000
Message-ID: <246827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246827
X-GitHub-Login: yoav-lavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- vscode-extensions.eamodio.gitlens: 13.4.0 -> 14.1.1
- vscode-extensions.gruntfuggly.todo-tree: 0.0.224 -> 0.0.226
- vscode-extensions.tyriar.sort-lines: 1.9.1 -> 1.10.2
- vscode-extensions.rust-lang.rust-analyzer: 0.3.1426 -> 0.3.1607
- vscode-extensions.esbenp.prettier-vscode: 9.19.0 -> 10.1.0
- vscode-extensions.jnoortheen.nix-ide: 0.2.1 -> 0.2.2
- vscode-extensions.pkief.material-icon-theme: 4.25.0 -> 4.29.0
- vscode-extensions.github.vscode-pull-request-github: 0.66.0 -> 0.68.1
- vscode-extensions.bmalehorn.vscode-fish: 1.0.33 -> 1.0.35
- vscode-extensions.tamasfe.even-better-toml: 0.19.0 -> 0.19.2

Closes: #246432 
Closes: #246430 
Closes: #246428 
Closes: #246427 
Closes: #246424
Closes: #246422
Closes: #246421 
Closes: #246420 
Closes: #246418 
Closes: #246416

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246827
base-commit: af8d4ab4af0f011b3edff4753d444146df8ea5cb
