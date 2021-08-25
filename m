From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: 0.4.8 -> 0.4.9
Date: Wed, 25 Aug 2021 04:56:15 +0000
Message-ID: <135624.c905182560@nixpkgs.nixlore.dev>
In-Reply-To: <135624@nixpkgs.nixlore.dev>
References: <135624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135624#issuecomment-905182560
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135624` at 6f9c7b1f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dateutils

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/dateutils/default.nix:1:50:
```
  |
1 | { lib, stdenv, fetchurl, autoreconfHook, tzdata, fetchpatch }:
  |                                                  ^
```
--------

Result of `nixpkgs-review pr 135624` at 6f9c7b1f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dateutils
