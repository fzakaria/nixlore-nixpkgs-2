From: "usmcamp0811" <usmcamp0811@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] Vim plugins
Date: Sat, 12 Aug 2023 19:25:14 +0000
Message-ID: <248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762
X-GitHub-Login: usmcamp0811
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Added the following Vim Plugins:

  "frabjous/knap"
  "David-Kunz/markid"
  "anuvyklack/fold-preview.nvim"
  "weirongxu/plantuml-previewer.vim"
  "chipsenkbeil/distant.nvim"
  "anuvyklack/pretty-fold.nvim"
  "samjwill/nvim-unception"
  "phaazon/mind.nvim"
  "s1n7ax/nvim-search-and-replace"
  "jbyuki/nabla.nvim" # Need to add
  "samodostal/image.nvim"
  "gorbit99/codewindow.nvim"
  "RRethy/nvim-treesitter-textsubjects"
  "bytesnake/vim-graphical-preview"
  "ii14/neorepl.nvim"
  "https://gitlab.com/usmcamp0811/nvim-julia-autotest"

All are ones from my config that I'm porting to NixVim.

## Things done

Ran `./update.py add <plugin>`

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248762
base-commit: 3948b3ca4f3bfee7c52697e5c11e266756d7e8a2
