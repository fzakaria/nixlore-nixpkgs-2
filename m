From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.adjusttext: 0.7.3.1 -> 0.8.0
Date: Wed, 22 Feb 2023 17:46:38 +0000
Message-ID: <216960.c1440498361@nixpkgs.nixlore.dev>
In-Reply-To: <216960@nixpkgs.nixlore.dev>
References: <216960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216960#issuecomment-1440498361
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plotnine failure is unrelated:
```
error: builder for '/nix/store/chsycg3gsdvi3sbvlyrq4czlw2skksji-python3.11-scikit-misc-0.1.4.drv' failed with exit code 1;
       last 10 log lines:
       >   Enabled     : SSE SSE2 SSE3
       >   Flags       : -msse -msse2 -msse3
       >   Extra checks: none
       >
       > CPU dispatch  :
       >   Requested   : 'max -xop -fma4'
       >   Enabled     : SSSE3 SSE41 POPCNT SSE42 AVX F16C FMA3 AVX2 AVX512F AVX512CD AVX512_SKX AVX512_CLX AVX512_CNL AVX512_ICL
       >   Generated   : none
       > INFO: CCompilerOpt.cache_flush[857] : write cache to path -> /build/scikit-misc-0.1.4/build/temp.linux-x86_64-cpython-311/ccompiler_opt_cache_clib.py
       > /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/chsycg3gsdvi3sbvlyrq4czlw2skksji-python3.11-scikit-misc-0.1.4.drv'.
error: 1 dependencies of derivation '/nix/store/r4bwaj1pqb0iaqiq47kg0n19h1p8z9vx-python3.11-plotnine-0.10.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pmy07ky4qqiim07yvvavr5cfqqxym1vq-review-shell.drv' failed to build
```
