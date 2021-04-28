From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydroxide: 0.2.17 -> 0.2.18
Date: Wed, 28 Apr 2021 17:38:14 +0000
Message-ID: <121053.c828646416@nixpkgs.nixlore.dev>
In-Reply-To: <121053@nixpkgs.nixlore.dev>
References: <121053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121053#issuecomment-828646416
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121053` at 72513d75 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 121053` at 72513d75 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
