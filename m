From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc961: init at 9.6.1
Date: Sat, 11 Feb 2023 22:13:56 +0000
Message-ID: <210973.rc1103703823@nixpkgs.nixlore.dev>
In-Reply-To: <210973.patch.e3b8b316a7f1@nixpkgs.nixlore.dev>
References: <210973@nixpkgs.nixlore.dev> <210973.patch.e3b8b316a7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210973#discussion_r1103703823
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -0,0 +1,50 @@
> [...]
> +  libiserv = null;
> +  mtl = null;
> +  parsec = null;
> +  pretty = null;
> +  process = null;
> +  rts = null;
> +  stm = null;
> +  system-cxx-std-lib = null;

need to check if this makes sense (also `rts` and `hpc`) – if they are not on hackage it's probably sensible to remove them here.
