From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.awesome-wm-widgets: init at a83ba6ff7
Date: Tue, 24 Aug 2021 17:29:51 +0000
Message-ID: <135272.c904837759@nixpkgs.nixlore.dev>
In-Reply-To: <135272@nixpkgs.nixlore.dev>
References: <135272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135272#issuecomment-904837759
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135272` at 855c6571 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- lua51Packages.awesome-wm-widgets <https://gist.github.com/8c2ef5271e5a280fffb496d725d6b0ed>
- luaPackages.awesome-wm-widgets <https://gist.github.com/414cc05bd5582f33aa7c9645b4e2401d> (lua52Packages.awesome-wm-widgets)
- lua53Packages.awesome-wm-widgets <https://gist.github.com/5cf42a6c7bb6bb66709c9bba63f0815d>
- luajitPackages.awesome-wm-widgets <https://gist.github.com/225453bb162dca02508d18c3023fa550>

  4 packages built successfully:

- lua51Packages.vicious
- luaPackages.vicious (lua52Packages.vicious)
- lua53Packages.vicious
- luajitPackages.vicious

  13 suggestions:

- warning: unused-argument

Unused argument: `gnulib`.
Near pkgs/top-level/lua-packages.nix:9:20:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                    ^
```
- warning: unused-argument

Unused argument: `expat`.
Near pkgs/top-level/lua-packages.nix:9:57:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                                         ^
```
- warning: unused-argument

Unused argument: `cyrus_sasl`.
Near pkgs/top-level/lua-packages.nix:11:15:
```
   |
11 | , postgresql, cyrus_sasl
   |               ^
```
- warning: unused-argument

Unused argument: `pcre`.
Near pkgs/top-level/lua-packages.nix:9:3:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |   ^
```
- warning: unused-argument

Unused argument: `oniguruma`.
Near pkgs/top-level/lua-packages.nix:9:9:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |         ^
```
- warning: unused-argument

Unused argument: `unzip`.
Near pkgs/top-level/lua-packages.nix:8:26:
```
  |
8 | { fetchurl, stdenv, lua, unzip, pkg-config
  |                          ^
```
- warning: unused-argument

Unused argument: `openssl`.
Near pkgs/top-level/lua-packages.nix:9:48:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                                ^
```
- warning: unused-argument

Unused argument: `glibc`.
Near pkgs/top-level/lua-packages.nix:9:33:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                 ^
```
- warning: unused-argument

Unused argument: `tre`.
Near pkgs/top-level/lua-packages.nix:9:28:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                            ^
```
- warning: unused-argument

Unused argument: `postgresql`.
Near pkgs/top-level/lua-packages.nix:11:3:
```
   |
11 | , postgresql, cyrus_sasl
   |   ^
```
- warning: unused-argument

Unused argument: `autoreconfHook`.
Near pkgs/top-level/lua-packages.nix:10:3:
```
   |
10 | , autoreconfHook, gnum4
   |   ^
```
- warning: unused-argument

Unused argument: `gnum4`.
Near pkgs/top-level/lua-packages.nix:10:19:
```
   |
10 | , autoreconfHook, gnum4
   |                   ^
```
- warning: unused-argument

Unused argument: `sqlite`.
Near pkgs/top-level/lua-packages.nix:9:40:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                        ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135272` at 855c6571 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- lua51Packages.awesome-wm-widgets <https://gist.github.com/bc23e90b604b5057a6d1bd591ca67580>
- luaPackages.awesome-wm-widgets <https://gist.github.com/58194d57d3bd3486b4b9bb94b5251ba8> (lua52Packages.awesome-wm-widgets)
- lua53Packages.awesome-wm-widgets <https://gist.github.com/f6110f8c07ab10d92fe56014e0b5356b>
- luajitPackages.awesome-wm-widgets <https://gist.github.com/0f4d8eb371eac47792dd5b9a231d2ead>

  4 packages built successfully:

- lua51Packages.vicious
- luaPackages.vicious (lua52Packages.vicious)
- lua53Packages.vicious
- luajitPackages.vicious

  13 suggestions:

- warning: unused-argument

Unused argument: `expat`.
Near pkgs/top-level/lua-packages.nix:9:57:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                                         ^
```
- warning: unused-argument

Unused argument: `oniguruma`.
Near pkgs/top-level/lua-packages.nix:9:9:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |         ^
```
- warning: unused-argument

Unused argument: `autoreconfHook`.
Near pkgs/top-level/lua-packages.nix:10:3:
```
   |
10 | , autoreconfHook, gnum4
   |   ^
```
- warning: unused-argument

Unused argument: `postgresql`.
Near pkgs/top-level/lua-packages.nix:11:3:
```
   |
11 | , postgresql, cyrus_sasl
   |   ^
```
- warning: unused-argument

Unused argument: `pcre`.
Near pkgs/top-level/lua-packages.nix:9:3:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |   ^
```
- warning: unused-argument

Unused argument: `cyrus_sasl`.
Near pkgs/top-level/lua-packages.nix:11:15:
```
   |
11 | , postgresql, cyrus_sasl
   |               ^
```
- warning: unused-argument

Unused argument: `tre`.
Near pkgs/top-level/lua-packages.nix:9:28:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                            ^
```
- warning: unused-argument

Unused argument: `openssl`.
Near pkgs/top-level/lua-packages.nix:9:48:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                                ^
```
- warning: unused-argument

Unused argument: `unzip`.
Near pkgs/top-level/lua-packages.nix:8:26:
```
  |
8 | { fetchurl, stdenv, lua, unzip, pkg-config
  |                          ^
```
- warning: unused-argument

Unused argument: `gnulib`.
Near pkgs/top-level/lua-packages.nix:9:20:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                    ^
```
- warning: unused-argument

Unused argument: `glibc`.
Near pkgs/top-level/lua-packages.nix:9:33:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                 ^
```
- warning: unused-argument

Unused argument: `sqlite`.
Near pkgs/top-level/lua-packages.nix:9:40:
```
  |
9 | , pcre, oniguruma, gnulib, tre, glibc, sqlite, openssl, expat
  |                                        ^
```
- warning: unused-argument

Unused argument: `gnum4`.
Near pkgs/top-level/lua-packages.nix:10:19:
```
   |
10 | , autoreconfHook, gnum4
   |                   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
