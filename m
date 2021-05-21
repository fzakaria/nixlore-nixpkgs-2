From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcltls: 1.6.7 -> 1.7.21
Date: Fri, 21 May 2021 23:43:26 +0000
Message-ID: <123942.c846311418@nixpkgs.nixlore.dev>
In-Reply-To: <123942@nixpkgs.nixlore.dev>
References: <123942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123942#issuecomment-846311418
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123942` at eb1a7074 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tcltls

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/libraries/tcltls/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchurl, tcl, openssl }:
  |        ^
```
