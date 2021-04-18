From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B2 -> B3
Date: Sun, 18 Apr 2021 02:31:55 +0000
Message-ID: <119764.c821919894@nixpkgs.nixlore.dev>
In-Reply-To: <119764@nixpkgs.nixlore.dev>
References: <119764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119764#issuecomment-821919894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119764` at 7a1ac724 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- looking-glass-client

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/looking-glass-client/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, cmake, pkg-config, SDL2, SDL2_ttf
  |                                 ^
```
