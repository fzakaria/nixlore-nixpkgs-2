From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl530: backport aarch64-darwin patch
Date: Fri, 05 Mar 2021 15:13:16 +0000
Message-ID: <114527.c791481583@nixpkgs.nixlore.dev>
In-Reply-To: <114527@nixpkgs.nixlore.dev>
References: <114527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114527#issuecomment-791481583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114527` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- perl530

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

perl530:

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/vpf836m1n85gvhn69r1c7lbbzpimfq4l-gcc-wrapper-10.2.0' doesn't match anything in file '/nix/store/rwz5fi9qzhvr4cfgrgbaksh34x42n6wh-perl-5.30.3/lib/perl5/5.30.3/x86_64-linux-thread-multi/Config_heavy.pl'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/83v85gh23qvbhpkswdgn6m5ymrzr48wh-perl-5.30.3-man' doesn't match anything in file '/nix/store/rwz5fi9qzhvr4cfgrgbaksh34x42n6wh-perl-5.30.3/lib/perl5/5.30.3/x86_64-linux-thread-multi/Config_heavy.pl'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
