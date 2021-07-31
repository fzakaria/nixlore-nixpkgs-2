From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> 2021-07-09
Date: Sat, 31 Jul 2021 09:55:10 +0000
Message-ID: <132197.c890322459@nixpkgs.nixlore.dev>
In-Reply-To: <132197@nixpkgs.nixlore.dev>
References: <132197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132197#issuecomment-890322459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132197` at 1c909de5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tahoe-lafs

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/networking/p2p/tahoe-lafs/default.nix:1:3:
```
  |
1 | { fetchurl, lib, nettools, python3Packages, texinfo, fetchFromGitHub }:
  |   ^
```
--------

Result of `nixpkgs-review pr 132197` at 1c909de5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tahoe-lafs

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/networking/p2p/tahoe-lafs/default.nix:1:3:
```
  |
1 | { fetchurl, lib, nettools, python3Packages, texinfo, fetchFromGitHub }:
  |   ^
```
