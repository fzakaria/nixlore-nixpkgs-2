From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soxr: add patch to fix aarch64-darwin compilation
Date: Sun, 28 Feb 2021 14:55:42 +0000
Message-ID: <114516.c787465285@nixpkgs.nixlore.dev>
In-Reply-To: <114516@nixpkgs.nixlore.dev>
References: <114516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114516#issuecomment-787465285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114516` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- soxr

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

soxr:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/audio/soxr/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
