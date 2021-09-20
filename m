From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Mon, 20 Sep 2021 15:57:26 +0000
Message-ID: <138523.rc712303865@nixpkgs.nixlore.dev>
In-Reply-To: <138523.patch.a51af7d41755@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev> <138523.patch.a51af7d41755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#discussion_r712303865
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -140,20 +143,35 @@ stdenv.mkDerivation rec {
> 
>    src = fetchurl binDistUsed.src;
> 
> +  # Note that for GHC 8.10 versions <= 8.10.5, the GHC HQ musl bindist

I think this sentence is missing a word.
