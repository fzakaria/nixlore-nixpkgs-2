From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 2.3.4 -> 2.3.5
Date: Wed, 16 Dec 2020 07:27:13 +0000
Message-ID: <106731.c745825228@nixpkgs.nixlore.dev>
In-Reply-To: <106731@nixpkgs.nixlore.dev>
References: <106731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106731#issuecomment-745825228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
-x86_64-linux-gnu.so
  Setting up data for gemm. 1000 iters,  nO=384 nI=384 batch_size=2000
  Blis gemm...
  Total: 11032014.6484375
  5.20 seconds
  Numpy (lapack) gemm...
  BLAS : Program is Terminated. Because you tried to allocate too many memory regions.
  BLAS : Program is Terminated. Because you tried to allocate too many memory regions.
  /nix/store/iab5r4liiwpijdvy5ri755wjf3pha2z4-setuptools-check-hook/nix-support/setup-hook: line 4:  9618 Segmentation fault      (core dumped) /nix/store/z2i5h9nvk51iism38d3ia5gf85w3nqyn-python3-3.7.9/bin/python3.7 nix_run_setup test
cannot build derivation '/nix/store/gbh4yrva40bqa7bs5xm5ymwfssgr2szc-python3.7-thinc-7.4.5.drv': 1 dependencies couldn't be built
```
but probably related to https://github.com/xianyi/OpenBLAS/pull/2995
