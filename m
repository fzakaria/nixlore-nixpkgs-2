From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageMagick: 7.0.10 -> 7.0.11
Date: Mon, 02 Aug 2021 14:29:30 +0000
Message-ID: <132237.rc681020101@nixpkgs.nixlore.dev>
In-Reply-To: <132237.rc681004339@nixpkgs.nixlore.dev>
References: <132237@nixpkgs.nixlore.dev> <132237.rc681004339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132237#discussion_r681020101
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16969,10 +16969,10 @@ let
>  
>    PerlMagick = buildPerlPackage rec {

Since the distribution is called `Image-Magick` i think we should rename the attribute to `ImageMagick` (without the hyphen) to match the conventions elsewhere in perl-packages, and alias `PerlMagick` to it.
