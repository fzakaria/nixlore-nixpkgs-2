From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossutil: init at 1.7.6
Date: Wed, 11 Aug 2021 06:42:26 +0000
Message-ID: <133413.c896544662@nixpkgs.nixlore.dev>
In-Reply-To: <133413@nixpkgs.nixlore.dev>
References: <133413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133413#issuecomment-896544662
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133413` at be53eb4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ossutil

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/admin/ossutil/default.nix:13:15:
```
   |
13 |   patches = [ ./use_go_mod.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/admin/ossutil/default.nix:1:3:
```
  |
1 | { stdenv, lib, buildGoModule, fetchFromGitHub, fetchpatch }:
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/admin/ossutil/default.nix:1:48:
```
  |
1 | { stdenv, lib, buildGoModule, fetchFromGitHub, fetchpatch }:
  |                                                ^
```
--------

Result of `nixpkgs-review pr 133413` at 134b4a64 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ossutil
