From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageMagick: 7.0.10 -> 7.0.11
Date: Mon, 02 Aug 2021 14:10:01 +0000
Message-ID: <132237.rc681004147@nixpkgs.nixlore.dev>
In-Reply-To: <132237.patch.f173c7747616@nixpkgs.nixlore.dev>
References: <132237@nixpkgs.nixlore.dev> <132237.patch.f173c7747616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132237#discussion_r681004147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16969,10 +16969,10 @@ let
> [...]
>    PerlMagick = buildPerlPackage rec {
>      pname = "PerlMagick";
> -    version = "7.0.10";
> +    version = "7.0.11";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/J/JC/JCRISTY/PerlMagick-${version}.tar.gz";
> -      sha256 = "1x05hdb3b6qs36x958b4w46qanvkqm6rpc44rlq4rd2w3gbp4lhx";
> +      url = "mirror://cpan/authors/id/J/JC/JCRISTY/Image-Magick-${version}.tar.gz";

Lets create an alias.
