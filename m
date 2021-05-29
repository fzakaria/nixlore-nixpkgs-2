From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediawiki: 1.35.2 -> 1.36.0
Date: Sat, 29 May 2021 23:55:10 +0000
Message-ID: <124910.c850915868@nixpkgs.nixlore.dev>
In-Reply-To: <124910@nixpkgs.nixlore.dev>
References: <124910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124910#issuecomment-850915868
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124910` at b36019e9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mediawiki
- nixos-install-tools

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/servers/web-apps/mediawiki/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, writeText }:
  |                          ^
```
--------

Result of `nixpkgs-review pr 124910` at b36019e9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mediawiki
- nixos-install-tools

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/servers/web-apps/mediawiki/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, makeWrapper, writeText }:
  |                          ^
```
