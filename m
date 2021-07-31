From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydroxide: 0.2.19 -> 0.2.20
Date: Sat, 31 Jul 2021 14:49:18 +0000
Message-ID: <132221.c890359437@nixpkgs.nixlore.dev>
In-Reply-To: <132221@nixpkgs.nixlore.dev>
References: <132221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132221#issuecomment-890359437
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132221` at 501ec4cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydroxide

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/hydroxide/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, fetchpatch }:
  |                                        ^
```
--------

Result of `nixpkgs-review pr 132221` at 501ec4cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydroxide

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/hydroxide/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, fetchpatch }:
  |                                        ^
```
