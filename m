From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Thu, 17 Sep 2020 08:07:10 +0000
Message-ID: <98043.rc490051437@nixpkgs.nixlore.dev>
In-Reply-To: <98043.rc490018071@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev> <98043.rc490018071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#discussion_r490051437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    mpfr
> +    suitesparse
> +    utf8proc
> +    mbedtls
> +    libssh2
> +    curl
> +    libgit2
> +    patchelf

See https://github.com/JuliaLang/julia/blob/ff174120aad91e1a838b5cf99bd2b97c14aab2f5/contrib/fixup-libgfortran.sh#L34-L44 for example.
