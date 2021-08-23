From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erigon: 2021.08.02 -> 2021.08.03
Date: Mon, 23 Aug 2021 02:59:00 +0000
Message-ID: <135135.c903403731@nixpkgs.nixlore.dev>
In-Reply-To: <135135@nixpkgs.nixlore.dev>
References: <135135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135135#issuecomment-903403731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135135` at 91562761 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- erigon

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/blockchains/erigon.nix:1:3:
```
  |
1 | { stdenv, lib, buildGoModule, fetchFromGitHub }:
  |   ^
```
--------

Result of `nixpkgs-review pr 135135` at 91562761 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- erigon

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/blockchains/erigon.nix:1:3:
```
  |
1 | { stdenv, lib, buildGoModule, fetchFromGitHub }:
  |   ^
```
