From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.31.24 -> 14.31.32
Date: Mon, 08 Mar 2021 11:33:48 +0000
Message-ID: <115006.c792694491@nixpkgs.nixlore.dev>
In-Reply-To: <115006@nixpkgs.nixlore.dev>
References: <115006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115006#issuecomment-792694491
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115006` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sage
- sageWithDoc
```
builder for '/nix/store/vrxszdhr2ppd671xljg6ir2bclayrfvm-sage-tests-9.2.drv' failed with exit code 1; last 10 log lines:
  sage -t --long --random-seed=0 /nix/store/5psdp31izdr3bl472m4cyrh0ny7vwskb-sage-src-9.2/src/sage/sandpiles/sandpile.py  # 3 doctests failed
  sage -t --long --random-seed=0 /nix/store/5psdp31izdr3bl472m4cyrh0ny7vwskb-sage-src-9.2/src/sage/stats/hmm/hmm.pyx  # 2 doctests failed
  sage -t --long --random-seed=0 /nix/store/5psdp31izdr3bl472m4cyrh0ny7vwskb-sage-src-9.2/src/sage/stats/distributions/discrete_gaussian_lattice.py  # 1 doctest failed
  sage -t --long --random-seed=0 /nix/store/5psdp31izdr3bl472m4cyrh0ny7vwskb-sage-src-9.2/src/sage/structure/coerce.pyx  # 6 doctests failed
  sage -t --long --random-seed=0 /nix/store/5psdp31izdr3bl472m4cyrh0ny7vwskb-sage-src-9.2/src/sage/symbolic/function.pyx  # 1 doctest failed
  sage -t --long --random-seed=0 /nix/store/5psdp31izdr3bl472m4cyrh0ny7vwskb-sage-src-9.2/src/sage/symbolic/ring.pyx  # 1 doctest failed
  ----------------------------------------------------------------------
  Total time for all tests: 3170.5 seconds
      cpu time: 15978.9 seconds
      cumulative wall time: 21157.5 seconds
cannot build derivation '/nix/store/fhi29cp353n9l43xd357hnqflj1j5mxg-sage-9.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7f4qqkqipk0q48rmvpcs2a0wgk94dj0i-sage-9.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9bm3qnvnsqwnv2wc3rir6b5cy31afypj-env.drv': 2 dependencies couldn't be built
```
  1 package built:

- jmol

`jmol` itself is working fine.
