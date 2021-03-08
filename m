From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: init 2.4.39
Date: Mon, 08 Mar 2021 20:47:59 +0000
Message-ID: <108433.c793065657@nixpkgs.nixlore.dev>
In-Reply-To: <108433@nixpkgs.nixlore.dev>
References: <108433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108433#issuecomment-793065657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108433` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- bedops

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bedops:

When evaluating attribute ‘bedops’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-static' doesn't match anything in file 'docs/assets/reference/statistics/Makefile'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
