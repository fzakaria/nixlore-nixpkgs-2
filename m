From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ryujinx,yuzu-ea,yuzu-mainline}: bump
Date: Wed, 07 Jul 2021 02:51:05 +0000
Message-ID: <129492.c875229596@nixpkgs.nixlore.dev>
In-Reply-To: <129492@nixpkgs.nixlore.dev>
References: <129492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129492#issuecomment-875229596
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129492` at 32b01d8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- yuzu-ea <https://gist.github.com/84718ae402dec358041335eb86b75c4a>
- yuzu-mainline <https://gist.github.com/de840591a21c807fe7c1cad0bf890c29>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129492` at 8f99e3fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ryujinx
- yuzu-ea
- yuzu-mainline

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/misc/emulators/yuzu/base.nix:2:16:
```
  |
2 | , stdenv, lib, fetchFromGitHub, wrapQtAppsHook
  |                ^
```
