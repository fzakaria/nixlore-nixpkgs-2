From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tree-sitter: update grammars to fix nvim-treesitter for vim syntax
Date: Wed, 11 May 2022 21:27:07 +0000
Message-ID: <172607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172607
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`tree-sitter-vim` is outdated and older than `nvim-treesitter`'s queries, causing highlighting failures.
After the update, `:checkhealth nvim-treesitter` reports no errors and the highlighting works well.

Also add me as maintainer and update keys (can be verified [via GitHub](https://github.com/oxalica.gpg)).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- tree-sitter-grammars.tree-sitter-c-sharp
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-elixir
- tree-sitter-grammars.tree-sitter-go
- tree-sitter-grammars.tree-sitter-haskell
- tree-sitter-grammars.tree-sitter-html
- tree-sitter-grammars.tree-sitter-java
- tree-sitter-grammars.tree-sitter-latex
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-org-nvim
- tree-sitter-grammars.tree-sitter-php
- tree-sitter-grammars.tree-sitter-pug
- tree-sitter-grammars.tree-sitter-ql
- tree-sitter-grammars.tree-sitter-rust
- tree-sitter-grammars.tree-sitter-scala
- tree-sitter-grammars.tree-sitter-vim

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Tested via `neovim`
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172607
base-commit: cdb8f017e7e4ca155646b87bd56dc5a57dec0fd4
