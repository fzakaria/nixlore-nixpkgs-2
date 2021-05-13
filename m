From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 08:13:45 +0000
Message-ID: <122800.c840398998@nixpkgs.nixlore.dev>
In-Reply-To: <122800@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#issuecomment-840398998
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122800` at 6f747a3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cxxopts
- ydotool

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/cxxopts/default.nix:4:3:
```
  |
4 |   name = "cxxopts";
  |   ^
```
Near pkgs/development/libraries/cxxopts/default.nix:5:3:
```
  |
5 |   version = "unstable-2020-12-14";
  |   ^
```
--------

Result of `nixpkgs-review pr 122800` at 6f747a3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cxxopts
- ydotool

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/cxxopts/default.nix:4:3:
```
  |
4 |   name = "cxxopts";
  |   ^
```
Near pkgs/development/libraries/cxxopts/default.nix:5:3:
```
  |
5 |   version = "unstable-2020-12-14";
  |   ^
```
