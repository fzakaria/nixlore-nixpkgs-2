From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Fri, 27 Aug 2021 23:51:37 +0000
Message-ID: <133753.rc697769244@nixpkgs.nixlore.dev>
In-Reply-To: <133753.rc697596729@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.rc697596729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r697769244
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10445,6 +10445,21 @@ let
> [...]
> +    pname = "Image-OCR-Tesseract";
> +    version = "1.26";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/Image-OCR-Tesseract-1.26.tar.gz";
> +      sha256 = "98d904266a7062f09c9b46f77c4e94529e1fe99339e3f83fda1f92013f007cea";
> +    };
> +    nativeBuildInputs = [ pkgs.which ];
> +    propagatedBuildInputs = [ FileFindRule FileWhich LEOCHARRECLI StringShellQuote pkgs.tesseract pkgs.imagemagick ];

No worries, glad to help out (and happy you found your solution!) :rocket:
