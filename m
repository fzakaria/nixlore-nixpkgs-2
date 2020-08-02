From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: update
Date: Sun, 02 Aug 2020 03:07:48 +0000
Message-ID: <94507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94507
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
follow-up to: #93686

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/94507
20 packages built:
vimPlugins.ale vimPlugins.coc-fzf vimPlugins.coc-spell-checker vimPlugins.conjure vimPlugins.cpsm vimPlugins.fugitive vimPlugins.git-messenger-vim vimPlugins.julia-vim vimPlugins.lexima-vim vimPlugins.neoformat vimPlugins.neuron-vim vimPlugins.nvim-treesitter vimPlugins.quick-scope vimPlugins.vim-floaterm vimPlugins.vim-ps1 vimPlugins.vim-snippets vimPlugins.vim-test vimPlugins.vim-visual-multi vimPlugins.vim-vsnip vimPlugins.vimtex
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94507
base-commit: b0d334f2f2a71d74ca494fd502404aaf5e7d1d79
