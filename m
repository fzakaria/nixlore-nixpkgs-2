From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] tree-sitter: add and update grammars; vimPlugins: update
Date: Sat, 18 Sep 2021 23:50:20 +0000
Message-ID: <138476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138476
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

adds tree sitter grammars for clojure, dart, elisp, rst, and vim
switched to a maintained version of tree-sitter-zig which is used by nvim-treesitter, see https://github.com/nvim-treesitter/nvim-treesitter/pull/1675
updates tree sitter grammars
updates vim plugins because nvim-treesitter includes changes that are needed for the new version of tree-sitter-fennel

https://github.com/sogaiu/tree-sitter-clojure
https://github.com/usernobody14/tree-sitter-dart
https://github.com/wilfred/tree-sitter-elisp
https://github.com/stsewd/tree-sitter-rst
https://github.com/vigoux/tree-sitter-viml
https://github.com/maxxnino/tree-sitter-zig

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138476
base-commit: 1cf01b5215032228c9a3c7860adde5ee0e0cc160
