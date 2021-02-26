From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8104: add ghc-8.10.4
Date: Fri, 26 Feb 2021 17:12:34 +0000
Message-ID: <114458.rc583790161@nixpkgs.nixlore.dev>
In-Reply-To: <114458.patch.8a0ee311d8fa@nixpkgs.nixlore.dev>
References: <114458@nixpkgs.nixlore.dev> <114458.patch.8a0ee311d8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114458#discussion_r583790161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -0,0 +1,256 @@
> [...]
> +, bootPkgs
> +, autoconf, automake, coreutils, fetchpatch, fetchurl, perl, python3, m4, sphinx
> +, bash
> +
> +, libiconv ? null, ncurses
> +
> +, # GHC can be built with system libffi or a bundled one.
> +  libffi ? null

Those packages should always be defined and overwriting with null is not ideal.
