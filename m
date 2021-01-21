From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPlugins.chadtree: init at 2021-01-21
Date: Thu, 21 Jan 2021 16:45:23 +0000
Message-ID: <110364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110364
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add a [fairly popular Neovim plugin](https://github.com/ms-jpq/chadtree)

###### Things done

~Will run `nix-review`~

Output:
```
$ nix-env -f /Users/yuuki/.cache/nixpkgs-review/pr-110364/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
vimPlugins.chadtree (init at 2021-01-21)

33 packages updated:
spacevim vimPlugins.ale (2021-01-16 → 2021-01-20) vimPlugins.ci_dark (2020-12-25 → 2021-01-20) vimPlugins.denite-nvim (2021-01-16 → 2021-01-21) vimPlugins.denite (2021-01-16 → 2021-01-21) vimPlugins.fern-vim (2021-01-17 → 2021-01-20) vimPlugins.fzf-lsp-nvim (2020-12-24 → 2021-01-19) vimPlugins.fzf-vim (2021-01-17 → 2021-01-20) vimPlugins.gitsigns-nvim (2021-19-01 → 2021-01-19) vimPlugins.lightline-ale (2021-01-16 → 2021-01-19) vimPlugins.lualine-nvim (2021-01-15 → 2021-01-20) vimPlugins.neoformat (2021-01-16 → 2021-01-20) vimPlugins.neosnippet-snippets (2021-01-15 → 2021-01-20) vimPlugins.The_NERD_tree (2021-01-19 → 2021-01-20) vimPlugins.nerdtree (2021-01-19 → 2021-01-20) vimPlugins.nvim-dap (2021-01-17 → 2021-01-20) vimPlugins.nvim-gdb (2021-01-08 → 2021-01-20) vimPlugins.nvim-jdtls (2021-01-19 → 2021-01-17) vimPlugins.nvim-lspconfig (2021-01-18 → 2021-01-21) vimPlugins.nvim-tree-lua (2021-01-17 → 2021-01-20) vimPlugins.nvim-treesitter (2021-01-15 → 2021-01-21) vimPlugins.nvim-ts-rainbow (2021-01-16 → 2021-01-21) vimplugin-playground vimPlugins.plenary-nvim (2021-01-18 → 2021-01-21) vimPlugins.tagbar (2021-01-15 → 2021-01-21) vimPlugins.Tagbar (2021-01-15 → 2021-01-21) vimPlugins.telescope-fzy-native-nvim (2021-01-02 → 2020-12-31) vimPlugins.telescope-nvim (2021-01-18 → 2021-01-20) vimPlugins.vim-floaterm (2021-01-15 → 2021-01-21) vimPlugins.vim-go (2021-01-17 → 2021-01-20) vimPlugins.vim-orgmode (2020-10-15 → 2021-01-20) vimPlugins.vim-snippets (2021-01-17 → 2021-01-20) vimPlugins.yats-vim (2021-01-10 → 2021-01-21)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/yuuki/.cache/nixpkgs-review/pr-110364/build.nix
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
getting attributes of path '/usr/lib/libSystem.B.dylib: No such file or directory
(use '--show-trace' to show detailed location information)

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/110364

30 packages failed to build:
spacevim vimPlugins.Tagbar vimPlugins.nerdtree vimPlugins.ale vimPlugins.ci_dark vimPlugins.denite vimPlugins.fern-vim vimPlugins.fzf-lsp-nvim vimPlugins.fzf-vim vimPlugins.gitsigns-nvim vimPlugins.lightline-ale vimPlugins.lualine-nvim vimPlugins.neoformat vimPlugins.neosnippet-snippets vimPlugins.nvim-dap vimPlugins.nvim-gdb vimPlugins.nvim-jdtls vimPlugins.nvim-lspconfig vimPlugins.nvim-tree-lua vimPlugins.nvim-treesitter vimPlugins.nvim-ts-rainbow vimPlugins.playground vimPlugins.plenary-nvim vimPlugins.telescope-fzy-native-nvim vimPlugins.telescope-nvim vimPlugins.vim-floaterm vimPlugins.vim-go vimPlugins.vim-orgmode vimPlugins.vim-snippets vimPlugins.yats-vim

1 package built:
vimPlugins.chadtree

error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/mkig36ixq3kjlxhwrnhrdphnyzqmz3rr-spacevim-1.5.0.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/1hwr21l5cqq23gw5smh7xdfw2gw0djfk-vimplugin-tagbar-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/p9k95vf5rvlh87w8f9jn4359sbyfkrk4-vimplugin-nerdtree-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/0zmhgf3cshid9l8miw61n6ryr6q8d6qc-vimplugin-ale-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/1ch0a71nw2lvi6wqzydd19s2fqn5k8cs-vimplugin-ci_dark-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/6nriw3fp7k2qgp4wsnjrxy6m6ifnvh46-vimplugin-denite-nvim-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/blvimmn9bj8rlzdfc923bkh9rab3xd4b-vimplugin-fern-vim-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/65zx7f9q2kaynw3pxk8wzhjv9b4k4bi0-vimplugin-fzf-lsp-nvim-2021-01-19.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/6ri74qy1jdj378837jxrk4vb8w3n70v0-vimplugin-fzf-vim-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/zjw7fjp1z7nps51hz3hs6jxj98lw4dri-vimplugin-gitsigns-nvim-2021-01-19.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/33863750yy5dx225zxyh78yxcjh4fdag-vimplugin-lightline-ale-2021-01-19.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/x1336ddyr2y3vrzc6753v87zj0qfd1hi-vimplugin-lualine-nvim-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/xhcvp8ry8918gg1qzn2px6318wv11a3k-vimplugin-neoformat-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/m3c43kina7rzgvpkj7spq8mr19nywszb-vimplugin-neosnippet-snippets-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/s32v9xgniw2ym33p9vx78i3zg7zmq5v8-vimplugin-nvim-dap-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/klb4pbkcb120vsy2b3nrjanhj76q4jsp-vimplugin-nvim-gdb-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/dp4dhg4xjyfklw9g15xh6cybyzdgkcbk-vimplugin-nvim-jdtls-2021-01-17.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/4r4qah57hymidk0xcflbkzamyryqycnj-vimplugin-nvim-lspconfig-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/6njsmclncqjkccsxgpqcmgrxh7j421ax-vimplugin-nvim-tree-lua-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/ww0sdrzr5x25yxs1p6km203vgvazh1lq-vimplugin-nvim-treesitter-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/838yjr96jccgn0lbcawxpm85dw7q4abp-vimplugin-nvim-ts-rainbow-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/yqpjf72vfi83j0nz13lxpkxq0z9lnmy3-vimplugin-playground-2021-01-19.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/m3pml562kkn9xs4647zxrjafnks3zblj-vimplugin-plenary-nvim-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/wy8mv1srv4ccwjyy3rafdqqzi4s89p1v-vimplugin-telescope-fzy-native-nvim-2020-12-31.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/rq3vlfshc91hhcpk9fdkrrvq8dclmx8x-vimplugin-telescope-nvim-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/n62mwgd52lpasy7hq8232di74q2sl3lc-vimplugin-vim-floaterm-2021-01-21.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/qgbdnkmilsr555ri8imd3y5lj3vi0hwd-vimplugin-vim-go-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/b1fadh2mxw0r5yvcs6w4g66kmgrb27mg-vimplugin-vim-orgmode-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/hn43fs1785j8nkwnzbp3vwh1mnj4aa38-vimplugin-vim-snippets-2021-01-20.drv' is not available
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
build log of '/nix/store/qvpmwnipqk6qapg7m7p239la99icv48r-vimplugin-yats-vim-2021-01-21.drv' is not available
$ nix-shell /Users/yuuki/.cache/nixpkgs-review/pr-110364/shell.nix
these 6 paths will be fetched (1.46 MiB download, 7.85 MiB unpacked):
  /nix/store/860hfijyay9fhihyi3yx1cnks7xv03xg-bash-interactive-4.4-p23-info
  /nix/store/8bai73gdad4bh4h1aj0h8254f9xnx641-bash-interactive-4.4-p23
  /nix/store/c000j0qk9xn7443n856kf5aim0n3fvdq-bash-interactive-4.4-p23-dev
  /nix/store/i2bsfy53lhdk7khyqpqm2lir9zhbq3z8-bash-interactive-4.4-p23-man
  /nix/store/m7vjr697nngmz760cvxpdanr1741zwwv-bash-interactive-4.4-p23-doc
  /nix/store/qx392yyigjmj6rzn8d5v70pb7v1fvnv7-readline-7.0p5
copying path '/nix/store/m7vjr697nngmz760cvxpdanr1741zwwv-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/860hfijyay9fhihyi3yx1cnks7xv03xg-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/i2bsfy53lhdk7khyqpqm2lir9zhbq3z8-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/qx392yyigjmj6rzn8d5v70pb7v1fvnv7-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/8bai73gdad4bh4h1aj0h8254f9xnx641-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/c000j0qk9xn7443n856kf5aim0n3fvdq-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110364
base-commit: 8391b54b2f09cc2787d904c7a3d3187baa635f67
