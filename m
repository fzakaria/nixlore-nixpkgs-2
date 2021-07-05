From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrsonnet: 0.3.8 -> 0.4.0
Date: Mon, 05 Jul 2021 11:21:29 +0000
Message-ID: <129313.c874034947@nixpkgs.nixlore.dev>
In-Reply-To: <129313@nixpkgs.nixlore.dev>
References: <129313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129313#issuecomment-874034947
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129313` at 6215b656 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jrsonnet

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/compilers/jrsonnet/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, rustPlatform }:
  |   ^
```
--------

Result of `nixpkgs-review pr 129313` at 6215b656 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jrsonnet <https://gist.github.com/87e6b457375e02c1febe3fde9d0d5c8b>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/compilers/jrsonnet/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, rustPlatform }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
