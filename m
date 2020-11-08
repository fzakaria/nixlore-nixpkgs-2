From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Sun, 08 Nov 2020 12:42:35 +0000
Message-ID: <101933.rc519386749@nixpkgs.nixlore.dev>
In-Reply-To: <101933.rc513567225@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.rc513567225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r519386749
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +    arpack fftw fftwSinglePrec gmp libgit2 mpfr blas openlibm
> +    openspecfun pcre2 lapack
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  # doCheck = !stdenv.isDarwin;
> +  # checkTarget = "testall";

yes
