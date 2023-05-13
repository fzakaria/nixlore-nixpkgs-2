From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPlugins: update
Date: Sat, 13 May 2023 17:35:36 +0000
Message-ID: <231709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231709
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

follow up to #231257, #231268, and #231424 to actually add these plugins

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.openscad-nvim

  113 packages built:

- vimPlugins.ChatGPT-nvim
- vimPlugins.LazyVim
- vimPlugins.SchemaStore-nvim
- vimPlugins.alpha-nvim
- vimPlugins.auto-session
- vimPlugins.barbar-nvim
- vimPlugins.barbecue-nvim
- vimPlugins.bufferline-nvim
- vimPlugins.catppuccin-nvim
- vimPlugins.ccc-nvim
- vimPlugins.cmp-clippy
- vimPlugins.cmp-copilot
- vimPlugins.cmp-dap
- vimPlugins.cmp-dictionary
- vimPlugins.cmp-digraphs
- vimPlugins.cmp-fish
- vimPlugins.cmp-fuzzy-buffer
- vimPlugins.cmp-fuzzy-path
- vimPlugins.cmp-git
- vimPlugins.cmp-greek
- vimPlugins.cmp-look
- vimPlugins.cmp-neosnippet
- vimPlugins.cmp-npm
- vimPlugins.cmp-nvim-lsp-signature-help
- vimPlugins.cmp-nvim-tags
- vimPlugins.cmp-pandoc-nvim
- vimPlugins.cmp-rg
- vimPlugins.cmp-snippy
- vimPlugins.cmp-tabnine
- vimPlugins.cmp-tmux
- vimPlugins.cmp-vim-lsp
- vimPlugins.cmp-vimwiki-tags
- vimPlugins.cmp-zsh
- vimPlugins.codeium-vim
- vimPlugins.completion-treesitter
- vimPlugins.copilot-cmp
- vimPlugins.crates-nvim
- vimPlugins.deol-nvim
- vimPlugins.diffview-nvim
- vimPlugins.dressing-nvim
- vimPlugins.elixir-tools-nvim
- vimPlugins.flutter-tools-nvim
- vimPlugins.friendly-snippets
- vimPlugins.fzf-lua
- vimPlugins.git-blame-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.hare-vim
- vimPlugins.harpoon
- vimPlugins.kanagawa-nvim
- vimPlugins.lazy-lsp-nvim
- vimPlugins.lazy-nvim
- vimPlugins.lean-nvim
- vimPlugins.leap-ast-nvim
- vimPlugins.legendary-nvim
- vimPlugins.lf-vim
- vimPlugins.lsp-zero-nvim
- vimPlugins.lspsaga-nvim-original
- vimPlugins.mason-lspconfig-nvim
- vimPlugins.mason-nvim
- vimPlugins.mason-tool-installer-nvim
- vimPlugins.mini-nvim
- vimPlugins.neo-tree-nvim
- vimPlugins.neoconf-nvim
- vimPlugins.neodev-nvim
- vimPlugins.neoformat
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.neotest-go
- vimPlugins.nightfox-nvim
- vimPlugins.nlsp-settings-nvim
- vimPlugins.noice-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-base16
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-highlite
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-lua-gf
- vimPlugins.nvim-metals
- vimPlugins.nvim-notify
- vimPlugins.nvim-osc52
- vimPlugins.nvim-snippy
- vimPlugins.nvim-spectre
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.octo-nvim
- vimPlugins.onenord-nvim
- vimPlugins.orgmode
- vimPlugins.playground
- vimPlugins.refactoring-nvim
- vimPlugins.rest-nvim
- vimPlugins.scope-nvim
- vimPlugins.slimv
- vimPlugins.smart-splits-nvim
- vimPlugins.ssr
- vimPlugins.tabby-nvim
- vimPlugins.treesj
- vimPlugins.typescript-vim
- vimPlugins.unison
- vimPlugins.vifm-vim
- vimPlugins.vim-colorschemes
- vimPlugins.vim-dadbod-ui
- vimPlugins.vim-floaterm
- vimPlugins.vim-move
- vimPlugins.vim-signify
- vimPlugins.vim-xkbswitch
- vimPlugins.vim-zettel
- vimPlugins.vim9-stargate
- vimPlugins.vimwiki
- vimPlugins.which-key-nvim
- vimPlugins.wiki-ft-vim
- vimPlugins.wiki-vim

###### Things done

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231709
base-commit: 80b81b2fc053acf268dd50175aafba0fb8c8bb68
