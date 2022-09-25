From: "vchuravy" <vchuravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Sun, 25 Sep 2022 12:49:01 +0000
Message-ID: <191926.c1257186742@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1257186742
X-GitHub-Login: vchuravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can see what patches Julia uses on its dependencies for a particular version by looking here:

That is not accurate for LLVM and LibUV. For Julia 1.8 we switched from maintaing a patchlist to maintaing a fork. So to see the patches we carry for LLVM 13: https://github.com/JuliaLang/llvm-project/compare/llvmorg-13.0.1...julia-13.0.1-3 (also see spack as a reference https://github.com/spack/spack/blob/5dc440ea92dbc1763f76c19b350c17355f96c5dc/var/spack/repos/builtin/packages/julia/package.py#L148)

Similarly the libuv patches are maintained here https://github.com/Julialang/libuv, but I am less familiar with those.
