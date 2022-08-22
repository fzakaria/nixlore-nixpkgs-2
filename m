From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim nix tree-sitter grammar doesn't work
Date: Mon, 22 Aug 2022 07:53:19 +0000
Message-ID: <187834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187834
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nix grammar isn't working, there is no highlighting at all.

### Steps To Reproduce
Steps to reproduce the behavior:
Open a .nix file in neovim

### Additional context
Inside :checkhealth
```
  - ERROR: nix(highlights): ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: query: invalid node type at position 268
    nix(highlights) is concatenated from the following files:
    | [ERROR]:"/nix/store/7chxpc59yrihgwz7h5ghg5kqyaz3s0b1-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/nix/highlights.scm", failed to load: ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: query: invalid node type at position 268
  - ERROR: nix(locals): ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: query: invalid node type at position 16
    nix(locals) is concatenated from the following files:
    | [ERROR]:"/nix/store/7chxpc59yrihgwz7h5ghg5kqyaz3s0b1-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesitter/queries/nix/locals.scm", failed to load: ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: query: invalid node type at position 16
  - ERROR: nix(folds): ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: query: invalid node type at position 86
```
### Notify maintainers
 @Profpatsch @oxalica

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60-xanmod1, NixOS, 22.11 (Raccoon), 22.11pre402057.13711c9ab9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"home-manager, nixos"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187834
