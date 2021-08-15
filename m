From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.clever-f-vim: init at 2021-07-07
Date: Sun, 15 Aug 2021 05:30:12 +0000
Message-ID: <134092.c898998141@nixpkgs.nixlore.dev>
In-Reply-To: <134092@nixpkgs.nixlore.dev>
References: <134092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134092#issuecomment-898998141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134092` at 84407625 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.chadtree
- vimPlugins.clever-f-vim
- vimPlugins.luasnip
- vimPlugins.nord-nvim
- vimPlugins.nvim-lspconfig
- vimPlugins.wilder-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
--------

Result of `nixpkgs-review pr 134092` at 84407625 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spacevim
