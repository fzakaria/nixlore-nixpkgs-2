From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 13:57:10 +0000
Message-ID: <135667.rc695779491@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc695726549@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc695726549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695779491
X-GitHub-Login: inkpot-monkey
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

Any idea why the tests are failing? Its building on my machine with
`nix build .#perlPackages.BarcodeZBar`
