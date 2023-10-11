From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Wed, 11 Oct 2023 21:18:59 +0000
Message-ID: <260299.c1758559173@nixpkgs.nixlore.dev>
In-Reply-To: <260299@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#issuecomment-1758559173
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, for another PR, it would be cool to explore using `lld` to link the `rocmPackages` since I suspect that will help speed up the insanely long build times of things like `rocsolver`.
> 
> Just an idea, since `flang` does support `lld`, but not related to this and not strictly needed :)

Does [rocm-modules/5/llvm/stage-3/clang.nix#L53-L59](https://github.com/NixOS/nixpkgs/blob/6f2581d35cdf00ee35bcfb90017eccb248854549/pkgs/development/rocm-modules/5/llvm/stage-3/clang.nix#L53-L59) not use the lld linker? Or is this about gfortran?
