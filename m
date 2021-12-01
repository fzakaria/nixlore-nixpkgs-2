From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.nvim-treesitter{,-textobjects}: use default branch and update
Date: Wed, 01 Dec 2021 11:12:31 +0000
Message-ID: <148124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148124
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The usage of `0.5-compat` branch is no longer needed per #148040.

Tested via `neovim`.

###### Things done

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  63 packages built:

- spacevim
- vimPlugins.SchemaStore-nvim
- vimPlugins.aerial-nvim
- vimPlugins.aurora
- vimPlugins.chadtree
- vimPlugins.cmp-cmdline
- vimPlugins.cmp-omni
- vimPlugins.cmp-path
- vimPlugins.cmp-tabnine
- vimPlugins.compe-tmux
- vimPlugins.completion-treesitter
- vimPlugins.crates-nvim
- vimPlugins.deol-nvim
- vimPlugins.diffview-nvim
- vimPlugins.edge
- vimPlugins.git-worktree-nvim
- vimPlugins.gitlinker-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.goto-preview
- vimPlugins.gruvbox-material
- vimPlugins.gruvbox-nvim
- vimPlugins.indent-blankline-nvim
- vimPlugins.lean-nvim
- vimPlugins.luasnip
- vimPlugins.neovim-ayu
- vimPlugins.nord-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-bqf
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-notify
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.onedarkpro-nvim
- vimPlugins.packer-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.sonokai
- vimPlugins.srcery-vim
- vimPlugins.telescope-cheat-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.vifm-vim
- vimPlugins.vim-buffergator
- vimPlugins.vim-dispatch
- vimPlugins.vim-git
- vimPlugins.vim-liquid
- vimPlugins.vim-lsp
- vimPlugins.vim-matchup
- vimPlugins.vim-sandwich
- vimPlugins.vim-tpipeline
- vimPlugins.vim-ultest
- vimPlugins.vimspector
- vimPlugins.vimtex

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148124
base-commit: 461a7d223c7f32b4eb9727e07a93f873568ff0ad
