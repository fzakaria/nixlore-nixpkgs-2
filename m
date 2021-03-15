From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_10: build with icu67
Date: Mon, 15 Mar 2021 08:40:51 +0000
Message-ID: <116381.c799229634@nixpkgs.nixlore.dev>
In-Reply-To: <116381@nixpkgs.nixlore.dev>
References: <116381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116381#issuecomment-799229634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116381` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- postgresql_10

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

postgresql_10:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/ld' doesn't match anything in file '/nix/store/hpx22a0gmh584asj1q2bmy364lzzpazc-postgresql-10.16/lib/pgxs/src/Makefile.global'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
