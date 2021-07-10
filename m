From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: init at unstable-2021-07-09
Date: Sat, 10 Jul 2021 04:39:20 +0000
Message-ID: <129815.c877564356@nixpkgs.nixlore.dev>
In-Reply-To: <129815@nixpkgs.nixlore.dev>
References: <129815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129815#issuecomment-877564356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129815` at 109ab654 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- difftastic

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/text/difftastic/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform }:
  |        ^
```
--------

Result of `nixpkgs-review pr 129815` at 109ab654 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- difftastic

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/text/difftastic/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform }:
  |        ^
```
