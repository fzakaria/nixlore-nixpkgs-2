From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: backport test tweak for mpfr-4.1.1
Date: Thu, 15 Dec 2022 09:16:28 +0000
Message-ID: <203497.c1352766198@nixpkgs.nixlore.dev>
In-Reply-To: <203497@nixpkgs.nixlore.dev>
References: <203497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203497#issuecomment-1352766198
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And after applying a patch to mpfr the version check fails again :-/
```
Test Failed at /build/julia-1.8.3/usr/share/julia/stdlib/v1.8/MPFR_jll/test/runtests.jl:7
  Expression: vn == v"4.1.1"
   Evaluated: v"4.1.1-p1" == v"4.1.1"
```
