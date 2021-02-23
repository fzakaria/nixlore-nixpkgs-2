From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 3.14.0 -> 3.15.1
Date: Tue, 23 Feb 2021 08:59:37 +0000
Message-ID: <114063.c784017179@nixpkgs.nixlore.dev>
In-Reply-To: <114063@nixpkgs.nixlore.dev>
References: <114063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114063#issuecomment-784017179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114063` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- protobuf

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

protobuf:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/protobuf/generic-v3.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
