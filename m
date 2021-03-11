From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Thu, 11 Mar 2021 01:10:38 +0000
Message-ID: <115339.c796344102@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#issuecomment-796344102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115339` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- hol
- isabelle
- naproche
- polyml
- tlaps

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

hol:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"/usr/bin/dot"' doesn't match anything in file 'tools/buildutils.sml'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"/usr/bin/dot"' doesn't match anything in file 'help/src-sml/DOT'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
