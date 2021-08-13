From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Fri, 13 Aug 2021 20:37:31 +0000
Message-ID: <133785.c898708086@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898708086
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133785` at 5d739d66 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- luaPackages.gitsigns-nvim <https://gist.github.com/c3fe33cdb5eeb0c176e5e19791ffd8de> (lua52Packages.gitsigns-nvim)
- lua53Packages.gitsigns-nvim <https://gist.github.com/d9daa453bef857779724cf5582b5233b>

  15 packages built successfully:

- lua51Packages.gitsigns-nvim
- vimPlugins.plenary-nvim (lua51Packages.plenary-nvim)
- luaPackages.plenary-nvim (lua52Packages.plenary-nvim)
- lua53Packages.plenary-nvim
- luajitPackages.gitsigns-nvim
- luajitPackages.plenary-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.neogit
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/lua-modules/generated-packages.nix:9:9:
```
  |
9 | { self, stdenv, lib, fetchurl, fetchgit, ... } @ args:
  |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133785` at 5d739d66 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- luaPackages.gitsigns-nvim <https://gist.github.com/b004fabe9a7c67af434e3998f7eac400> (lua52Packages.gitsigns-nvim)
- lua53Packages.gitsigns-nvim <https://gist.github.com/08c0921eaf59ede9732a652e069efd06>

  8 packages built successfully:

- lua51Packages.gitsigns-nvim
- vimPlugins.plenary-nvim (lua51Packages.plenary-nvim)
- luaPackages.plenary-nvim (lua52Packages.plenary-nvim)
- lua53Packages.plenary-nvim
- luajitPackages.gitsigns-nvim
- luajitPackages.plenary-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/lua-modules/generated-packages.nix:9:9:
```
  |
9 | { self, stdenv, lib, fetchurl, fetchgit, ... } @ args:
  |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
