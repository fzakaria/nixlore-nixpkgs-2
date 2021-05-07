From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: 0.4.7 -> 0.4.8
Date: Fri, 07 May 2021 20:29:03 +0000
Message-ID: <122090.c834754510@nixpkgs.nixlore.dev>
In-Reply-To: <122090@nixpkgs.nixlore.dev>
References: <122090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122090#issuecomment-834754510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122090` at 5b4b1809 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
