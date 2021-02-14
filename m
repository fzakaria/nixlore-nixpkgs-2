From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: Ignore empty commits in update.py
Date: Sun, 14 Feb 2021 16:42:13 +0000
Message-ID: <113126.c778803569@nixpkgs.nixlore.dev>
In-Reply-To: <113126@nixpkgs.nixlore.dev>
References: <113126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113126#issuecomment-778803569
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113126` at 20448e7f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap

  34 packages built:

- spacevim <https://gist.github.com/cb409fcb2021522f6120008e94015fc3>
- vimPlugins.ale <https://gist.github.com/e568af58a4e78e308a4da4f99ab41ce9>
- vimPlugins.barbar-nvim <https://gist.github.com/317d1a2210691835b5a8446356227b1f>
- vimPlugins.chadtree <https://gist.github.com/8cf7fb611d72ed7e79314bf38ec43a71>
- vimPlugins.ci_dark <https://gist.github.com/785f625e0721843db3e1e2af020cadab>
- vimPlugins.coc-fzf <https://gist.github.com/53b827e5ed7f99d0ca635142dbc661b7>
- vimPlugins.compe-tabnine <https://gist.github.com/84455a3ec672b008ed5171b99e210fb5>
- vimPlugins.ghcid <https://gist.github.com/7f33e080edd554f8e64142897988a770>
- vimPlugins.git-messenger-vim <https://gist.github.com/fdc60ad51f63814e82947c652fd39bc1>
- vimPlugins.gitsigns-nvim <https://gist.github.com/b6bd625680e50090a57eccce7143f75b>
- vimPlugins.gruvbox-community <https://gist.github.com/b055b1cd98b9123abe97f672e9e952af>
- vimPlugins.lf-vim <https://gist.github.com/f402cebb3dd0387f3441de9272444024>
- vimPlugins.lspsaga-nvim <https://gist.github.com/67b3def89fc0c771f84b73b4370fed20>
- vimPlugins.lualine-nvim <https://gist.github.com/31725383396dea058798ee309922cba4>
- vimPlugins.nerdtree <https://gist.github.com/a0db3560a2540901b88190bff769e769>
- vimPlugins.nvim-compe <https://gist.github.com/87a072d412ce6a2d3b8eb5bfcd51bbf6>
- vimPlugins.nvim-dap <https://gist.github.com/4fa7860a868388ea476ce85bf6fee99b>
- vimPlugins.nvim-peekup <https://gist.github.com/c986b080a4a8abd9622d7e9769af6520>
- vimPlugins.nvim-treesitter <https://gist.github.com/f57e8cebe0b668c30f43bcdc4e999d5c>
- vimPlugins.nvim-web-devicons <https://gist.github.com/6ad4ab8f74b546ef48c41c4d2175dcce>
- vimPlugins.plenary-nvim <https://gist.github.com/8b1efa38f8dd26e80389a9573b4cdbf2>
- vimPlugins.sideways-vim <https://gist.github.com/8e8db1a14574653e9b775d6c3149b4b1>
- vimPlugins.splitjoin-vim <https://gist.github.com/45725ea314e32caace530d4d673055d2>
- vimPlugins.tagbar <https://gist.github.com/2ae733e8f4c28e355bcd0fda8f33331b>
- vimPlugins.telescope-nvim <https://gist.github.com/2e25db49216a10d32ade43f2a355ff95>
- vimPlugins.vim-airline-themes <https://gist.github.com/757417512a0856bef31e3c77d249bd83>
- vimPlugins.vim-fetch <https://gist.github.com/bb75c508a477d1e00c927079168dff71>
- vimPlugins.vim-floaterm <https://gist.github.com/01d36eedb81ecd7e79f97536980fdadc>
- vimPlugins.vim-fugitive <https://gist.github.com/dd7dc9bb28d3766b91e6a4afca6b2646>
- vimPlugins.vim-jsdoc <https://gist.github.com/1177a443771c7c99e991b91dc5e441fe>
- vimPlugins.vim-lsp <https://gist.github.com/e1c8fb2e5dc5f73adeadc43a212337db>
- vimPlugins.vim-monokai <https://gist.github.com/ec5b0b5bd14bc21be3e3686a6c9155af>
- vimPlugins.vimtex <https://gist.github.com/1efd14835b386071d906803d9e8c0e04>
- vimPlugins.vimux <https://gist.github.com/1285dfde0f863b3e0f9b2e54e18cee0f>

  66 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1557:5:
```
     |
1557 |     meta.homepage = "https://github.com/ndmitchell/ghcid/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1581:5:
```
     |
1581 |     meta.homepage = "https://github.com/rhysd/git-messenger.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1605:5:
```
     |
1605 |     meta.homepage = "https://github.com/lewis6991/gitsigns.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1689:5:
```
     |
1689 |     meta.homepage = "https://github.com/gruvbox-community/gruvbox/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2146:5:
```
     |
2146 |     meta.homepage = "https://github.com/ptzz/lf.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2278:5:
```
     |
2278 |     meta.homepage = "https://github.com/glepnir/lspsaga.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2290:5:
```
     |
2290 |     meta.homepage = "https://github.com/hoob3rt/lualine.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:267:5:
```
    |
267 |     meta.homepage = "https://github.com/romgrk/barbar.nvim/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2818:5:
```
     |
2818 |     meta.homepage = "https://github.com/preservim/nerdtree/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2926:5:
```
     |
2926 |     meta.homepage = "https://github.com/hrsh7th/nvim-compe/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2950:5:
```
     |
2950 |     meta.homepage = "https://github.com/mfussenegger/nvim-dap/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3070:5:
```
     |
3070 |     meta.homepage = "https://github.com/gennaro-tedesco/nvim-peekup/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3118:5:
```
     |
3118 |     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3178:5:
```
     |
3178 |     meta.homepage = "https://github.com/kyazdani42/nvim-web-devicons/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3394:5:
```
     |
3394 |     meta.homepage = "https://github.com/nvim-lua/plenary.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3767:5:
```
     |
3767 |     meta.homepage = "https://github.com/AndrewRadev/sideways.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3912:5:
```
     |
3912 |     meta.homepage = "https://github.com/AndrewRadev/splitjoin.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:399:5:
```
    |
399 |     meta.homepage = "https://github.com/ms-jpq/chadtree/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4056:5:
```
     |
4056 |     meta.homepage = "https://github.com/preservim/tagbar/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4141:5:
```
     |
4141 |     meta.homepage = "https://github.com/nvim-telescope/telescope.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:435:5:
```
    |
435 |     meta.homepage = "https://github.com/chuling/ci_dark/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4670:5:
```
     |
4670 |     meta.homepage = "https://github.com/vim-airline/vim-airline-themes/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:507:5:
```
    |
507 |     meta.homepage = "https://github.com/antoinemadec/coc-fzf/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5486:5:
```
     |
5486 |     meta.homepage = "https://github.com/wsdjeg/vim-fetch/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5558:5:
```
     |
5558 |     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5606:5:
```
     |
5606 |     meta.homepage = "https://github.com/tpope/vim-fugitive/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:6148:5:
```
     |
6148 |     meta.homepage = "https://github.com/heavenshell/vim-jsdoc/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:628:5:
```
    |
628 |     meta.homepage = "https://github.com/tzachar/compe-tabnine/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:6376:5:
```
     |
6376 |     meta.homepage = "https://github.com/prabirshrestha/vim-lsp/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:6521:5:
```
     |
6521 |     meta.homepage = "https://github.com/crusoexia/vim-monokai/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/dense-analysis/ale/";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8275:5:
```
     |
8275 |     meta.homepage = "https://github.com/lervag/vimtex/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8287:5:
```
     |
8287 |     meta.homepage = "https://github.com/preservim/vimux/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:1557:5:
```
     |
1557 |     meta.homepage = "https://github.com/ndmitchell/ghcid/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:1581:5:
```
     |
1581 |     meta.homepage = "https://github.com/rhysd/git-messenger.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:1605:5:
```
     |
1605 |     meta.homepage = "https://github.com/lewis6991/gitsigns.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:1689:5:
```
     |
1689 |     meta.homepage = "https://github.com/gruvbox-community/gruvbox/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2146:5:
```
     |
2146 |     meta.homepage = "https://github.com/ptzz/lf.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2278:5:
```
     |
2278 |     meta.homepage = "https://github.com/glepnir/lspsaga.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2290:5:
```
     |
2290 |     meta.homepage = "https://github.com/hoob3rt/lualine.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:267:5:
```
    |
267 |     meta.homepage = "https://github.com/romgrk/barbar.nvim/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2818:5:
```
     |
2818 |     meta.homepage = "https://github.com/preservim/nerdtree/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2926:5:
```
     |
2926 |     meta.homepage = "https://github.com/hrsh7th/nvim-compe/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2950:5:
```
     |
2950 |     meta.homepage = "https://github.com/mfussenegger/nvim-dap/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3070:5:
```
     |
3070 |     meta.homepage = "https://github.com/gennaro-tedesco/nvim-peekup/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3118:5:
```
     |
3118 |     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3178:5:
```
     |
3178 |     meta.homepage = "https://github.com/kyazdani42/nvim-web-devicons/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3394:5:
```
     |
3394 |     meta.homepage = "https://github.com/nvim-lua/plenary.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3767:5:
```
     |
3767 |     meta.homepage = "https://github.com/AndrewRadev/sideways.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3912:5:
```
     |
3912 |     meta.homepage = "https://github.com/AndrewRadev/splitjoin.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:399:5:
```
    |
399 |     meta.homepage = "https://github.com/ms-jpq/chadtree/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4056:5:
```
     |
4056 |     meta.homepage = "https://github.com/preservim/tagbar/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4141:5:
```
     |
4141 |     meta.homepage = "https://github.com/nvim-telescope/telescope.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:435:5:
```
    |
435 |     meta.homepage = "https://github.com/chuling/ci_dark/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4670:5:
```
     |
4670 |     meta.homepage = "https://github.com/vim-airline/vim-airline-themes/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:507:5:
```
    |
507 |     meta.homepage = "https://github.com/antoinemadec/coc-fzf/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5486:5:
```
     |
5486 |     meta.homepage = "https://github.com/wsdjeg/vim-fetch/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5558:5:
```
     |
5558 |     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5606:5:
```
     |
5606 |     meta.homepage = "https://github.com/tpope/vim-fugitive/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:6148:5:
```
     |
6148 |     meta.homepage = "https://github.com/heavenshell/vim-jsdoc/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:628:5:
```
    |
628 |     meta.homepage = "https://github.com/tzachar/compe-tabnine/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:6376:5:
```
     |
6376 |     meta.homepage = "https://github.com/prabirshrestha/vim-lsp/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:6521:5:
```
     |
6521 |     meta.homepage = "https://github.com/crusoexia/vim-monokai/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/dense-analysis/ale/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8275:5:
```
     |
8275 |     meta.homepage = "https://github.com/lervag/vimtex/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8287:5:
```
     |
8287 |     meta.homepage = "https://github.com/preservim/vimux/";
     |     ^
```
