From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use luajit-openresty with Neovim on aarch64-darwin
Date: Thu, 19 Aug 2021 15:54:39 +0000
Message-ID: <134791.c902030169@nixpkgs.nixlore.dev>
In-Reply-To: <134791@nixpkgs.nixlore.dev>
References: <134791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134791#issuecomment-902030169
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134791` at 4d3c205e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- luajit_openresty

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/luajit/default.nix:44:10:
```
   |
44 |   inherit name version;
   |          ^
```
Near pkgs/development/interpreters/luajit/default.nix:44:10:
```
   |
44 |   inherit name version;
   |          ^
```
--------

Result of `nixpkgs-review pr 134791` at fb5156c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- luajit_openresty

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/luajit/default.nix:44:10:
```
   |
44 |   inherit name version;
   |          ^
```
Near pkgs/development/interpreters/luajit/default.nix:44:10:
```
   |
44 |   inherit name version;
   |          ^
```
