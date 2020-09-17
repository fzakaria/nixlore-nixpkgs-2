From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Thu, 17 Sep 2020 07:08:15 +0000
Message-ID: <98043.rc490018071@nixpkgs.nixlore.dev>
In-Reply-To: <98043.patch.868324724260@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev> <98043.patch.868324724260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#discussion_r490018071
X-GitHub-Login: FRidh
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

`patchelf` should go into `nativeBuildInputs`. And why is it needed in a build from source?
