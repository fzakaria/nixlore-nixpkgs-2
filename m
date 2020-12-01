From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextFormat: 0.61 -> 0.62
Date: Tue, 01 Dec 2020 17:01:23 +0000
Message-ID: <105598.rc533573388@nixpkgs.nixlore.dev>
In-Reply-To: <105598.patch.adaf73fd8776@nixpkgs.nixlore.dev>
References: <105598@nixpkgs.nixlore.dev> <105598.patch.adaf73fd8776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105598#discussion_r533573388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21230,10 +21230,10 @@ let
> [...]
>    TextFormat = buildPerlModule {
>      pname = "Text-Format";
> -    version = "0.61";
> +    version = "0.62";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Text-Format-0.61.tar.gz";
> -      sha256 = "bb8a3b8ff515c85101baf553a769337f944a05cde81f111ae78aff416bf4ae2b";
> +      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Text-Format-0.62.tar.gz";

If we add rec to buildPerlModule we could replace the version with a varible.
