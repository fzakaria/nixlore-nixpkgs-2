From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyatv: 0.7.6 -> 0.7.7
Date: Sun, 14 Mar 2021 16:37:11 +0000
Message-ID: <116267.c798937919@nixpkgs.nixlore.dev>
In-Reply-To: <116267@nixpkgs.nixlore.dev>
References: <116267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116267#issuecomment-798937919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116267` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python38Packages.pyatv
- python39Packages.pyatv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.pyatv:

warning: unused-argument
Unused argument: `asynctest`.
Near pkgs/development/python-modules/pyatv/default.nix:4:3:
```
  |
4 | , asynctest
  |   ^
```
