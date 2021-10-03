From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.nightfox-nvim: init at 2021-10-01
Date: Sun, 03 Oct 2021 01:33:19 +0000
Message-ID: <140340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140340
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- vimPlugins update
- Package addition of https://github.com/EdenEast/nightfox.nvim
  Tested via neovim.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
1 package added:
vimPlugins.nightfox-nvim (init at 2021-10-01)

19 packages updated:
spacevim vimPlugins.agda-vim (2020-11-23 → 2021-10-02) vimPlugins.ale (2021-09-23 → 2021-10-02) vimPlugins.chadtree (2021-10-01 → 2021-10-02) vimPlugins.cmp_luasnip (2021-09-23 → 2021-10-02) vimPlugins.lualine-lsp-progress (2021-07-10 → 2021-10-02) vimPlugins.luasnip (2021-10-01 → 2021-10-02) vimPlugins.neosnippet-snippets (2021-09-11 → 2021-10-02) vimPlugins.nvim-base16 (2021-09-28 → 2021-10-02) vimPlugins.nvim-code-action-menu (2021-09-28 → 2021-10-02) vimPlugins.nvim-compe (2021-09-07 → 2021-10-02) vimPlugins.nvim-dap (2021-09-30 → 2021-10-02) vimPlugins.nvim-notify (2021-10-01 → 2021-10-02) vimPlugins.nvim-tree-lua (2021-10-01 → 2021-10-02) vimPlugins.rust-tools-nvim (2021-09-30 → 2021-10-01) vimPlugins.fugitive (2021-09-30 → 2021-10-01) vimPlugins.vim-fugitive (2021-09-30 → 2021-10-01) vimPlugins.vim-vsnip-integ (2021-09-28 → 2021-10-02) vimPlugins.vimtex (2021-09-30 → 2021-10-02)

19 packages built:
spacevim vimPlugins.agda-vim vimPlugins.ale vimPlugins.chadtree vimPlugins.cmp_luasnip vimPlugins.fugitive vimPlugins.lualine-lsp-progress vimPlugins.luasnip vimPlugins.neosnippet-snippets vimPlugins.nightfox-nvim vimPlugins.nvim-base16 vimPlugins.nvim-code-action-menu vimPlugins.nvim-compe vimPlugins.nvim-dap vimPlugins.nvim-notify vimPlugins.nvim-tree-lua vimPlugins.rust-tools-nvim vimPlugins.vim-vsnip-integ vimPlugins.vimtex


```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140340
base-commit: fa20572bbada24646fa635ef7f71047dcadfc867
