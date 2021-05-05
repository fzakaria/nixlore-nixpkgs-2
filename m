From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: 5.3.1 -> 5.3.2
Date: Wed, 05 May 2021 10:59:41 +0000
Message-ID: <121781.c832598848@nixpkgs.nixlore.dev>
In-Reply-To: <121781@nixpkgs.nixlore.dev>
References: <121781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121781#issuecomment-832598848
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121781` at fdd96712 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- knot-resolver

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/dns/knot-resolver/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch
  |                          ^
```
