From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: 5.5.2.5 -> 5.5.2.11
Date: Wed, 18 Aug 2021 01:50:14 +0000
Message-ID: <134393.c900750257@nixpkgs.nixlore.dev>
In-Reply-To: <134393@nixpkgs.nixlore.dev>
References: <134393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134393#issuecomment-900750257
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134393` at f1642920 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lp_solve

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/math/lp_solve/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, cctools, fixDarwinDylibNames }:
  |                          ^
```
