From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renoise: 3.2.2 -> 3.3.1
Date: Fri, 05 Mar 2021 00:57:33 +0000
Message-ID: <115115.c791063992@nixpkgs.nixlore.dev>
In-Reply-To: <115115@nixpkgs.nixlore.dev>
References: <115115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115115#issuecomment-791063992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115115` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- renoise

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

renoise:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/renoise/default.nix:70:5:
```
   |
70 |     maintainers = [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
