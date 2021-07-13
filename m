From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrsonnet: 0.4.1 -> 0.4.2
Date: Tue, 13 Jul 2021 11:37:05 +0000
Message-ID: <130088.c879013069@nixpkgs.nixlore.dev>
In-Reply-To: <130088@nixpkgs.nixlore.dev>
References: <130088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130088#issuecomment-879013069
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130088` at 3e5c6c24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 130088` at 3e5c6c24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
