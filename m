From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrsonnet: 0.4.0 -> 0.4.1
Date: Tue, 06 Jul 2021 18:53:34 +0000
Message-ID: <129455.c875003516@nixpkgs.nixlore.dev>
In-Reply-To: <129455@nixpkgs.nixlore.dev>
References: <129455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129455#issuecomment-875003516
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129455` at 69d84ca2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 129455` at 69d84ca2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
