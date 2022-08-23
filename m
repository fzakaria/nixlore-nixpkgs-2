From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 22:54:34 +0000
Message-ID: <183051.rc953172705@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc930582660@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc930582660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r953172705
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -29,31 +30,21 @@ buildPythonPackage rec {
> [...]
>      rev = "jax-v${version}";
> -    hash = "sha256-eGdAEZFHadNTHgciP4KMYHdwksz9g6un0Ar+A/KV5TE=";
> +    hash = "sha256-pIl7zzl82w5HHnJadH2vtCT4mYFd5YmM9iHC2GoJD6s=";
>    };
>  
> -  patches = [
> -    # See https://github.com/google/jax/issues/7944
> -    ./cache-fix.patch

Update: linked issue is closed now
