From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.32.15 -> 0.32.16
Date: Sun, 04 Apr 2021 18:30:11 +0000
Message-ID: <118480.c813079164@nixpkgs.nixlore.dev>
In-Reply-To: <118480@nixpkgs.nixlore.dev>
References: <118480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118480#issuecomment-813079164
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118480` at 9a3bd785 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-make

  2 suggestions:

- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/tools/rust/cargo-make/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, runCommand, fetchCrate, rustPlatform, Security, openssl, pkg-config
  |                          ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/rust/cargo-make/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, runCommand, fetchCrate, rustPlatform, Security, openssl, pkg-config
  |                ^
```
