From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 12:58:55 +0000
Message-ID: <135667.rc695726549@nixpkgs.nixlore.dev>
In-Reply-To: <135667.patch.e21c64bbf139@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.patch.e21c64bbf139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695726549
X-GitHub-Login: zakame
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
> +    src = "${zbar.src}/perl";

What's the difference with https://metacpan.org/release/SPADIX/Barcode-ZBar-0.04 ? Some glance at https://github.com/mchehab/zbar/commits/master/perl tells me there's substantial changes, but users may be confused as to the provenance of this module.

Might be worth convincing upstream to push a new version to CPAN.
