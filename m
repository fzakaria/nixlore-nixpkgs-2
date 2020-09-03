From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vimPlugins: Refactor coc-* plugins and fix coc-go
Date: Thu, 03 Sep 2020 05:21:37 +0000
Message-ID: <96993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96993
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I had an issue getting `coc-go` to work.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:
- vimPlugins.Tagbar (vimPlugins.tagbar)

- vimPlugins.clang_complete

- vimPlugins.coc-explorer

- vimPlugins.coc-go

- vimPlugins.coc-markdownlint

- vimPlugins.completion-nvim

- vimPlugins.csv (vimPlugins.csv-vim)

- vimPlugins.denite (vimPlugins.denite-nvim)

- vimPlugins.deol-nvim

- vimPlugins.nvim-lspconfig

- vimPlugins.nvim-treesitter

- vimPlugins.polyglot (vimPlugins.vim-polyglot)

- vimPlugins.vim-clap

- vimPlugins.vim-dirvish

- vimPlugins.vim-floaterm

- vimPlugins.vim-flutter

- vimPlugins.vim-html-template-literals

- vimPlugins.vim-lsp

- vimPlugins.vim-monokai

- vimPlugins.vim-sneak

- vimPlugins.vim-test

- vimPlugins.vim-vsnip

- vimPlugins.vimspector

- vimPlugins.vimtex

- vimPlugins.zenburn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96993
base-commit: d46e488795913c822d97628b4137da6727742e86
