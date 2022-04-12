From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Tue, 12 Apr 2022 01:37:13 +0000
Message-ID: <168213.rc847864239@nixpkgs.nixlore.dev>
In-Reply-To: <168213.rc847796594@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev> <168213.rc847796594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#discussion_r847864239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -73,6 +74,10 @@ stdenv.mkDerivation rec {
>        url = "${downloadsUrl}/${version}/ghc-${version}-x86_64-apple-darwin.tar.xz";
>        sha256 = "0s9188vhhgf23q3rjarwhbr524z6h2qga5xaaa2pma03sfqvvhfz";
>      };
> +    powerpc64le-linux = {
> +      url = "https://downloads.haskell.org/~ghc/8.6.5/ghc-8.6.5-powerpc64le-fedora29-linux.tar.xz";

Fixed and squashed.
