From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 4.1.0 -> 4.1.1
Date: Mon, 28 Nov 2022 19:40:29 +0000
Message-ID: <201678.c1329655600@nixpkgs.nixlore.dev>
In-Reply-To: <201678@nixpkgs.nixlore.dev>
References: <201678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201678#issuecomment-1329655600
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia` regressed: https://hydra.nixos.org/log/pr2mwrbaz0pi2z34li09rgx2064326vw-julia-1.8.3.drv

```
Test Failed at /build/julia-1.8.3/usr/share/julia/stdlib/v1.8/MPFR_jll/test/runtests.jl:7
  Expression: vn == v"4.1.0"
   Evaluated: v"4.1.1" == v"4.1.0"
ERROR: LoadError: Test run finished with errors
```

Proposed possible fix as: https://github.com/NixOS/nixpkgs/pull/203497
