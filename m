From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20201205_a5d85d0 -> pre20210219_548437c
Date: Thu, 11 Mar 2021 00:56:54 +0000
Message-ID: <109309.c796336586@nixpkgs.nixlore.dev>
In-Reply-To: <109309@nixpkgs.nixlore.dev>
References: <109309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-796336586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109309` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- nix-direnv: log was empty
- (nixpkgs-review): log was empty
- nix-update: log was empty
- nixFlakes: plain log <https://termbin.com/v5v3>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/a4c6112e9895fae68fff65e5d3f45219/raw/index.html>
- (nixUnstable): log was empty

  1 package failed to build and are new build failure:

- nix-review: log was empty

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
Cannot evaluate attribute ‘nixFlakes’ in ‘/nix/store/2pii6w5m7138dxg0vwjaxwnv8d8jrx1p-nixpkgs’.
