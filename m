From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eiskaltdcpp: remove build dependency from boost
Date: Mon, 22 Mar 2021 00:44:41 +0000
Message-ID: <116998.c803694075@nixpkgs.nixlore.dev>
In-Reply-To: <116998@nixpkgs.nixlore.dev>
References: <116998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116998#issuecomment-803694075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116998` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- eiskaltdcpp

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

eiskaltdcpp:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/eiskaltdcpp/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
