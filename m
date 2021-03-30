From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: 0.15.0 -> 0.16.0
Date: Tue, 30 Mar 2021 14:41:14 +0000
Message-ID: <118070.c810318442@nixpkgs.nixlore.dev>
In-Reply-To: <118070@nixpkgs.nixlore.dev>
References: <118070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118070#issuecomment-810318442
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118070` at 70aa6033 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kubeval

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/networking/cluster/kubeval/default.nix:1:40:
```
  |
1 | { lib, fetchFromGitHub, buildGoModule, makeWrapper }:
  |                                        ^
```
--------

Result of `nixpkgs-review pr 118070` at 70aa6033 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kubeval

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/networking/cluster/kubeval/default.nix:1:40:
```
  |
1 | { lib, fetchFromGitHub, buildGoModule, makeWrapper }:
  |                                        ^
```
