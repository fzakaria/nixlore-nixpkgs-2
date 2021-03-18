From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perldevel: 5.33.6 -> 5.33.7, perl-cross: 1.3.5 -> fdb64a1
Date: Thu, 18 Mar 2021 22:25:32 +0000
Message-ID: <116737.c802349440@nixpkgs.nixlore.dev>
In-Reply-To: <116737@nixpkgs.nixlore.dev>
References: <116737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116737#issuecomment-802349440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116737` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- perldevel

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

perldevel:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0' doesn't match anything in file '/nix/store/pfhn3013ghlnpvfv1yrlkyc5nkxh4kz7-perl-5.33.7/lib/perl5/5.33.7/x86_64-linux-thread-multi/Config_heavy.pl'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/wzn2h751as70b95w7zpn0c8xwzxms6kl-perl-5.33.7-man' doesn't match anything in file '/nix/store/pfhn3013ghlnpvfv1yrlkyc5nkxh4kz7-perl-5.33.7/lib/perl5/5.33.7/x86_64-linux-thread-multi/Config_heavy.pl'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
