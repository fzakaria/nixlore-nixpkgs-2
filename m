From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 13:08:44 +0000
Message-ID: <135667.rc695734601@nixpkgs.nixlore.dev>
In-Reply-To: <135667.patch.e21c64bbf139@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.patch.e21c64bbf139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695734601
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1221,6 +1221,23 @@ let
>      };
>    };
>  
> +  BarcodeZBar = buildPerlPackage {
> +    pname = "Barcode-ZBar";
> +    version = "0.04";
> +    src = "${pkgs.zbar.src}/perl";

~Can we use the CPAN source here for the perl package? Are there any drawbacks to doing that?~ Sorry, didn't see @zakame's review above which raised the concerns I was thinking about.
