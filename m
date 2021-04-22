From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.32.16 -> 0.32.17
Date: Thu, 22 Apr 2021 07:36:15 +0000
Message-ID: <120160.c824614511@nixpkgs.nixlore.dev>
In-Reply-To: <120160@nixpkgs.nixlore.dev>
References: <120160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120160#issuecomment-824614511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120160` at 9c72b076 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-make

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/rust/cargo-make/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, runCommand, fetchCrate, rustPlatform, Security, openssl, pkg-config
  |                ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/tools/rust/cargo-make/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, runCommand, fetchCrate, rustPlatform, Security, openssl, pkg-config
  |                          ^
```
--------

Result of `nixpkgs-review pr 120160` at 9c72b076 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-make
