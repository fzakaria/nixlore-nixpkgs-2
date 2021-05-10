From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chamber: 2.9.0 -> 2.10.0
Date: Mon, 10 May 2021 10:06:32 +0000
Message-ID: <122433.c836504303@nixpkgs.nixlore.dev>
In-Reply-To: <122433@nixpkgs.nixlore.dev>
References: <122433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122433#issuecomment-836504303
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122433` at b8c10b08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chamber

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/admin/chamber/default.nix:1:40:
```
  |
1 | { buildGoModule, lib, fetchFromGitHub, fetchpatch }:
  |                                        ^
```
--------

Result of `nixpkgs-review pr 122433` at b8c10b08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chamber

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/admin/chamber/default.nix:1:40:
```
  |
1 | { buildGoModule, lib, fetchFromGitHub, fetchpatch }:
  |                                        ^
```
