From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210308_1c0e3e4 -> pre20210317_8a5203d, nixos-rebuild: nix flake info -> nix flake metadata
Date: Fri, 19 Mar 2021 10:03:49 +0000
Message-ID: <116807.c802707348@nixpkgs.nixlore.dev>
In-Reply-To: <116807@nixpkgs.nixlore.dev>
References: <116807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116807#issuecomment-802707348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116807` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- (nixUnstable): log was empty

  4 packages failed to build and are new build failures:

- nix-direnv: log was empty
- nix-update: log was empty
- nixFlakes: plain log <https://termbin.com/4n2l>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/75df3b7d162f3fa62c878971e6fe469a/raw/index.html>
- nixpkgs-review: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nix-direnv:

warning: unused-argument
Unused argument: `nix`.
Near pkgs/tools/misc/nix-direnv/default.nix:1:42:
```
  |
1 | { lib, stdenv, fetchFromGitHub, gnugrep, nix, nixFlakes }:
  |                                          ^
```
nixFlakes:

warning: EvalError
Cannot evaluate attribute ‘nixFlakes’ in ‘/nix/store/dz8v9zc0krq3dqg5dkmk54xj5ls3ki8p-nixpkgs’.
