From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks nix bump
Date: Thu, 29 Jul 2021 22:54:07 +0000
Message-ID: <132004.c889511449@nixpkgs.nixlore.dev>
In-Reply-To: <132004@nixpkgs.nixlore.dev>
References: <132004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132004#issuecomment-889511449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132004` at a2a2bb32 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- lua51Packages.luarocks-nix
- lua51Packages.plenary-nvim
- luarocks-nix (luaPackages.luarocks-nix)
- luaPackages.plenary-nvim (lua52Packages.plenary-nvim)
- lua53Packages.luarocks-nix
- lua53Packages.plenary-nvim
- luajitPackages.luarocks-nix
- luajitPackages.plenary-nvim

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1534:14:
```
     |
1534 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/lua-modules/generated-packages.nix:8:34:
```
  |
8 | { self, lib, fetchurl, fetchgit, pkgs, ... } @ args:
  |                                  ^
```
--------

Result of `nixpkgs-review pr 132004` at a2a2bb32 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- lua51Packages.luarocks-nix
- lua51Packages.plenary-nvim
- luarocks-nix (luaPackages.luarocks-nix)
- luaPackages.plenary-nvim (lua52Packages.plenary-nvim)
- lua53Packages.luarocks-nix
- lua53Packages.plenary-nvim
- luajitPackages.luarocks-nix
- luajitPackages.plenary-nvim

  2 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/lua-modules/generated-packages.nix:8:34:
```
  |
8 | { self, lib, fetchurl, fetchgit, pkgs, ... } @ args:
  |                                  ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1534:14:
```
     |
1534 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
