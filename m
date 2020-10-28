From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Wed, 28 Oct 2020 16:01:31 +0000
Message-ID: <101933.rc513565713@nixpkgs.nixlore.dev>
In-Reply-To: <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r513565713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +  buildInputs = [
> +    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
> +    pcre2.dev blas lapack openlibm openspecfun readline utf8proc
> +    zlib
> +  ]
> +  ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
> +  ;

```suggestion
  ] ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices];
```
