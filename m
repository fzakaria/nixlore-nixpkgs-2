From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-openidc: 1.7.2-1 -> 1.7.4-1
Date: Sat, 17 Apr 2021 16:44:43 +0000
Message-ID: <119723.c821851756@nixpkgs.nixlore.dev>
In-Reply-To: <119723@nixpkgs.nixlore.dev>
References: <119723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119723#issuecomment-821851756
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119723` at a2bf5c09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- lua51Packages.lua-resty-http
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-resty-session
- luaPackages.lua-resty-http (lua52Packages.lua-resty-http)
- luaPackages.lua-resty-jwt (lua52Packages.lua-resty-jwt)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-openssl (lua52Packages.lua-resty-openssl)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- lua53Packages.lua-resty-http
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lua-resty-session
- luajitPackages.lua-resty-http
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session

  7 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:699:14:
```
    |
699 |     url    = mirror://luarocks/lua-resty-http-0.16.1-0.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:717:14:
```
    |
717 |     url    = mirror://luarocks/lua-resty-jwt-0.2.3-0.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:769:14:
```
    |
769 |     url    = mirror://luarocks/lua-resty-session-3.8-1.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1504:14:
```
     |
1504 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:753:14:
```
    |
753 |     url    = mirror://luarocks/lua-resty-openssl-0.7.2-1.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:735:14:
```
    |
735 |     url    = mirror://luarocks/lua-resty-openidc-1.7.4-1.src.rock;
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

Result of `nixpkgs-review pr 119723` at a2bf5c09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- lua51Packages.lua-resty-http
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-resty-session
- luaPackages.lua-resty-http (lua52Packages.lua-resty-http)
- luaPackages.lua-resty-jwt (lua52Packages.lua-resty-jwt)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-openssl (lua52Packages.lua-resty-openssl)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- lua53Packages.lua-resty-http
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lua-resty-session
- luajitPackages.lua-resty-http
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session

  7 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:699:14:
```
    |
699 |     url    = mirror://luarocks/lua-resty-http-0.16.1-0.src.rock;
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
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:717:14:
```
    |
717 |     url    = mirror://luarocks/lua-resty-jwt-0.2.3-0.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:769:14:
```
    |
769 |     url    = mirror://luarocks/lua-resty-session-3.8-1.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:753:14:
```
    |
753 |     url    = mirror://luarocks/lua-resty-openssl-0.7.2-1.src.rock;
    |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:1504:14:
```
     |
1504 |     url    = mirror://luarocks/readline-2.6-0.src.rock;
     |              ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/lua-modules/generated-packages.nix:735:14:
```
    |
735 |     url    = mirror://luarocks/lua-resty-openidc-1.7.4-1.src.rock;
    |              ^
```
