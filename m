From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] haskellPackages: update stackage and hackage
Date: Thu, 23 Sep 2021 00:16:50 +0000
Message-ID: <138596.rc714395532@nixpkgs.nixlore.dev>
In-Reply-To: <138596.patch.c57ad7ccb90a@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev> <138596.patch.c57ad7ccb90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596#discussion_r714395532
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.1.nix b/pkgs/development/compilers/ghc/9.2.1.nix
> @@ -311,9 +319,7 @@ stdenv.mkDerivation (rec {
>      # See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
>      # Linker failure on macOS:
>      # https://gitlab.haskell.org/ghc/ghc/-/issues/19950#note_373726

@sternenseemann I guess this can be removed from here?
