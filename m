From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regenkfs, remkrom: init at unstable-2020-10-17
Date: Sat, 24 Jul 2021 12:01:30 +0000
Message-ID: <131316.c886043534@nixpkgs.nixlore.dev>
In-Reply-To: <131316@nixpkgs.nixlore.dev>
References: <131316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131316#issuecomment-886043534
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131316` at fb03ece3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- regenkfs
- remkrom

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/knightos/remkrom/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, rustPlatform }:
  |   ^
```
--------

Result of `nixpkgs-review pr 131316` at fb03ece3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- regenkfs
- remkrom

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/knightos/remkrom/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, rustPlatform }:
  |   ^
```
