From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-example: init at 1.0.1
Date: Wed, 17 Feb 2021 14:45:44 +0000
Message-ID: <99348.c780604660@nixpkgs.nixlore.dev>
In-Reply-To: <99348@nixpkgs.nixlore.dev>
References: <99348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99348#issuecomment-780604660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 99348` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- kubectl-example

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

kubectl-example:

Unused argument: `stdenv`.
Near pkgs/applications/networking/cluster/kubectl-example/default.nix:1:3:
```
  |
1 | { stdenv, lib, buildGoModule, fetchFromGitHub }:
  |   ^
```
