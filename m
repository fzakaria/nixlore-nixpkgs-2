From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PDFAPI2: fix source url
Date: Thu, 10 Mar 2022 13:11:10 +0000
Message-ID: <163445.rc823701220@nixpkgs.nixlore.dev>
In-Reply-To: <163445.rc823059794@nixpkgs.nixlore.dev>
References: <163445@nixpkgs.nixlore.dev> <163445.rc823059794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163445#discussion_r823701220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17611,8 +17611,8 @@ let
>      pname = "PDF-API2";
>      version = "2.042";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/S/SS/SSIMMS/PDF-API2-2.038.tar.gz";
> -      sha256 = "dEfEdJsCp4T1JdPH7OmdNLChBHXbZQlvYxZ0jdL5vQk=";
> +      url = "mirror://cpan/authors/id/S/SS/SSIMMS/PDF-API2-2.042.tar.gz";

perlPackages has a strange trend torwards not using it.
