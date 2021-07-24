From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydroxide: 0.2.18 -> 0.2.19
Date: Sat, 24 Jul 2021 01:32:45 +0000
Message-ID: <131209.c885982441@nixpkgs.nixlore.dev>
In-Reply-To: <131209@nixpkgs.nixlore.dev>
References: <131209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131209#issuecomment-885982441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131209` at 23e2cf23 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 131209` at 23e2cf23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
