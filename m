From: "kilofox" <kilofox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vimPlugins: update + add 4 packages
Date: Tue, 25 Oct 2022 10:11:21 +0000
Message-ID: <197706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197706
X-GitHub-Login: kilofox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Added 4 packages and updated the rest.

Output of nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
4 packages added:
	vimPlugins.nvim-cokeline (init at 2022-09-11) vimPlugins.nvim-scrollbar (init at 2022-10-19) vimPlugins.tabby-nvim (init at 2022-10-17) vimPlugins.vim-bepoptimist (init at 2022-06-24)

	113 packages updated:
    vimPlugins.gitsigns-nvim (2022-10-16 → 2022-10-21) vimPlugins.lush-nvim (2022-10-16 → 2022-10-22) vimPlugins.nvim-cmp (2022-10-16 → 2022-10-22) vimPlugins.barbar-nvim (2022-10-20 → 2022-10-22) vimPlugins.catppuccin-nvim (2022-10-21 → 2022-10-24) vimPlugins.chad (2022-10-21 → 2022-10-25) vimplugin-cmp-clippy vimplugin-cmp-copilot vimplugin-cmp-dap vimplugin-cmp-dictionary vimplugin-cmp-digraphs vimplugin-cmp-fish vimplugin-cmp-fuzzy-buffer vimPlugins.cmp-fuzzy-path (2022-10-13 → 2022-10-23) vimplugin-cmp-git vimplugin-cmp-greek vimplugin-cmp-look vimplugin-cmp-neosnippet vimplugin-cmp-npm vimPlugins.cmp-nvim-lsp-document-symbol (2022-03-22 → 2022-10-24) vimplugin-cmp-nvim-lsp-signature-help vimplugin-cmp-nvim-tags vimplugin-cmp-pandoc.nvim vimplugin-cmp-rg vimplugin-cmp-snippy vimplugin-cmp-tmux vimplugin-cmp-vim-lsp vimplugin-cmp-vimwiki-tags vimplugin-cmp-zsh vimPlugins.coc-fzf (2022-10-05 → 2022-10-25) vimPlugins.coc-nvim (2022-10-21 → 2022-10-24) vimplugin-command-t vimplugin-command-t vimplugin-completion-treesitter vimPlugins.coq-artifacts (2022-10-21 → 2022-10-25) vimPlugins.coq-thirdparty (2022-10-21 → 2022-10-25) vimPlugins.coq_nvim (2022-10-21 → 2022-10-25) vimPlugins.dial-nvim (2022-10-18 → 2022-10-22) vimPlugins.dracula-vim (2022-03-24 → 2022-10-24) vimPlugins.fidget-nvim (2022-10-02 → 2022-10-25) vimplugin-flit.nvim vimPlugins.friendly-snippets (2022-10-12 → 2022-10-22) vimplugin-fuzzy.nvim vimPlugins.fzf-lua (2022-10-19 → 2022-10-23) vimPlugins.git-blame-nvim (2022-09-26 → 2022-10-23) vimPlugins.goto-preview (2022-07-19 → 2022-10-22) vimPlugins.gruvbox-community (2022-08-03 → 2022-10-24) vimplugin-gruvbox.nvim vimPlugins.gv-vim (2022-06-17 → 2022-10-25) vimplugin-lazy-lsp.nvim vimplugin-lean.nvim vimplugin-leap-ast.nvim vimPlugins.leap-nvim (2022-10-15 → 2022-10-23) vimplugin-lf.vim vimPlugins.lightspeed-nvim (2022-08-16 → 2022-10-21) vimPlugins.lsp-overloads-nvim (2022-10-12 → 2022-10-21) vimPlugins.lspcontainers-nvim (2022-06-25 → 2022-10-23) vimPlugins.lualine-nvim (2022-10-19 → 2022-10-23) vimPlugins.material-nvim (2022-10-20 → 2022-10-24) vimPlugins.mini-nvim (2022-10-21 → 2022-10-24) vimPlugins.neodev-nvim (2022-10-21 → 2022-10-25) vimPlugins.neoformat (2022-10-21 → 2022-10-23) vimPlugins.neogit (2022-10-02 → 2022-10-25) vimPlugins.neorg (2022-10-20 → 2022-10-23) vimPlugins.neovim-ayu (2022-10-20 → 2022-10-22) vimPlugins.nightfox-nvim (2022-10-20 → 2022-10-22) vimPlugins.noice-nvim (2022-10-21 → 2022-10-25) vimPlugins.nord-nvim (2022-10-17 → 2022-10-23) vimPlugins.nordic-nvim (2022-10-20 → 2022-10-23) vimPlugins.null-ls-nvim (2022-10-20 → 2022-10-24) vimPlugins.nvim-gdb (2022-07-26 → 2022-10-24) vimPlugins.nvim-hlslens (2022-10-19 → 2022-10-21) vimPlugins.nvim-jdtls (2022-10-19 → 2022-10-23) vimPlugins.nvim-lspconfig (2022-10-21 → 2022-10-25) vimPlugins.nvim-metals (2022-10-20 → 2022-10-24) vimPlugins.nvim-tree-lua (2022-10-18 → 2022-10-24) vimPlugins.nvim-treesitter (2022-10-20 → 2022-10-25) vimPlugins.nvim-treesitter-context (2022-10-15 → 2022-10-23) vimplugin-octo.nvim vimPlugins.onedark-nvim (2022-10-19 → 2022-10-22) vimPlugins.onedarkpro-nvim (2022-10-21 → 2022-10-24) vimPlugins.orgmode (2022-10-16 → 2022-10-23) vimPlugins.package-info-nvim (2022-09-25 → 2022-10-24) vimplugin-refactoring.nvim vimPlugins.registers-nvim (2022-10-14 → 2022-10-22) vimPlugins.rose-pine (2022-10-20 → 2022-10-24) vimPlugins.SchemaStore-nvim (2022-10-19 → 2022-10-24) vimPlugins.SpaceVim (2022-10-21 → 2022-10-25) vimPlugins.taskwiki (2022-06-28 → 2022-10-21) vimplugin-telescope-cheat.nvim vimplugin-telescope-frecency.nvim vimplugin-telescope-fzf-native.nvim vimplugin-telescope-fzf-writer.nvim vimplugin-telescope-fzy-native.nvim vimplugin-telescope-media-files.nvim vimplugin-telescope-symbols.nvim vimplugin-telescope-z.nvim vimplugin-telescope-zoxide vimPlugins.telescope-nvim (2022-10-09 → 2022-10-24) vimPlugins.tokyonight-nvim (2022-10-20 → 2022-10-23) vimPlugins.vifm-vim (2022-10-16 → 2022-10-21) vimplugin-vim-colorschemes vimPlugins.vim-floaterm (2022-09-08 → 2022-10-21) vimPlugins.vim-gitgutter (2022-08-24 → 2022-10-22) vimPlugins.gitgutter (2022-08-24 → 2022-10-22) vimPlugins.vim-jsonnet (2019-07-29 → 2022-10-24) vimPlugins.vim-lsp (2022-10-19 → 2022-10-25) vimPlugins.vim-tpipeline (2022-10-18 → 2022-10-23) vimPlugins.vim-vsnip (2022-10-15 → 2022-10-23) vimPlugins.vimspector (2022-10-21 → 2022-10-24) vimPlugins.vimtex (2022-10-20 → 2022-10-23) vimPlugins.which-key-nvim (2022-10-21 → 2022-10-25) vimPlugins.windows-nvim (2022-09-28 → 2022-10-22)

	2 packages marked as broken and skipped:
	vimPlugins.command_T vimPlugins.gitgutter

	115 packages built:
    vimPlugins.SchemaStore-nvim vimPlugins.SpaceVim vimPlugins.barbar-nvim vimPlugins.catppuccin-nvim vimPlugins.chad vimPlugins.cmp-clippy vimPlugins.cmp-copilot vimPlugins.cmp-dap vimPlugins.cmp-dictionary vimPlugins.cmp-digraphs vimPlugins.cmp-fish vimPlugins.cmp-fuzzy-buffer vimPlugins.cmp-fuzzy-path vimPlugins.cmp-git vimPlugins.cmp-greek vimPlugins.cmp-look vimPlugins.cmp-neosnippet vimPlugins.cmp-npm vimPlugins.cmp-nvim-lsp-document-symbol vimPlugins.cmp-nvim-lsp-signature-help vimPlugins.cmp-nvim-tags vimPlugins.cmp-pandoc-nvim vimPlugins.cmp-rg vimPlugins.cmp-snippy vimPlugins.cmp-tmux vimPlugins.cmp-vim-lsp vimPlugins.cmp-vimwiki-tags vimPlugins.cmp-zsh vimPlugins.coc-fzf vimPlugins.coc-nvim vimPlugins.command-t vimPlugins.completion-treesitter vimPlugins.coq-artifacts vimPlugins.coq-thirdparty vimPlugins.coq_nvim vimPlugins.dial-nvim vimPlugins.dracula-vim vimPlugins.fidget-nvim vimPlugins.flit-nvim vimPlugins.friendly-snippets vimPlugins.fuzzy-nvim vimPlugins.fzf-lua vimPlugins.git-blame-nvim vimPlugins.gitsigns-nvim vimPlugins.goto-preview vimPlugins.gruvbox-community vimPlugins.gruvbox-nvim vimPlugins.gv-vim vimPlugins.lazy-lsp-nvim vimPlugins.lean-nvim vimPlugins.leap-ast-nvim vimPlugins.leap-nvim vimPlugins.lf-vim vimPlugins.lightspeed-nvim vimPlugins.lsp-overloads-nvim vimPlugins.lspcontainers-nvim vimPlugins.lualine-nvim vimPlugins.lush-nvim vimPlugins.material-nvim vimPlugins.mini-nvim vimPlugins.neodev-nvim vimPlugins.neoformat vimPlugins.neogit vimPlugins.neorg vimPlugins.neovim-ayu vimPlugins.nightfox-nvim vimPlugins.noice-nvim vimPlugins.nord-nvim vimPlugins.nordic-nvim vimPlugins.null-ls-nvim vimPlugins.nvim-cmp vimPlugins.nvim-cokeline vimPlugins.nvim-gdb vimPlugins.nvim-hlslens vimPlugins.nvim-jdtls vimPlugins.nvim-lspconfig vimPlugins.nvim-metals vimPlugins.nvim-scrollbar vimPlugins.nvim-tree-lua vimPlugins.nvim-treesitter vimPlugins.nvim-treesitter-context vimPlugins.octo-nvim vimPlugins.onedark-nvim vimPlugins.onedarkpro-nvim vimPlugins.orgmode vimPlugins.package-info-nvim vimPlugins.refactoring-nvim vimPlugins.registers-nvim vimPlugins.rose-pine vimPlugins.tabby-nvim vimPlugins.taskwiki vimPlugins.telescope-cheat-nvim vimPlugins.telescope-frecency-nvim vimPlugins.telescope-fzf-native-nvim vimPlugins.telescope-fzf-writer-nvim vimPlugins.telescope-fzy-native-nvim vimPlugins.telescope-media-files-nvim vimPlugins.telescope-nvim vimPlugins.telescope-symbols-nvim vimPlugins.telescope-z-nvim vimPlugins.telescope-zoxide vimPlugins.tokyonight-nvim vimPlugins.vifm-vim vimPlugins.vim-bepoptimist vimPlugins.vim-colorschemes vimPlugins.vim-floaterm vimPlugins.vim-gitgutter vimPlugins.vim-jsonnet vimPlugins.vim-lsp vimPlugins.vim-tpipeline vimPlugins.vim-vsnip vimPlugins.vimspector vimPlugins.vimtex vimPlugins.which-key-nvim vimPlugins.windows-nvim

###### Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197706
base-commit: 21f94fd487ff3bcc9a4b77698eda4679b911b065
