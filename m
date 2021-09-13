From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.cheatsheet-nvim: init at 2021-08-20
Date: Mon, 13 Sep 2021 04:38:53 +0000
Message-ID: <137607.c917835073@nixpkgs.nixlore.dev>
In-Reply-To: <137607@nixpkgs.nixlore.dev>
References: <137607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137607#issuecomment-917835073
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137607` at 2965b49d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.chadtree
- vimPlugins.cheatsheet-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.mattn-calendar-vim
- vimPlugins.neoformat
- vimPlugins.nord-vim
- vimPlugins.nvim-cmp
- vimPlugins.vim-dadbod
- vimPlugins.vimtex

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:30:14:
```
   |
30 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:30:14:
```
   |
30 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
--------

Result of `nixpkgs-review pr 137607` at 2965b49d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spacevim
