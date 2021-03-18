From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Thu, 18 Mar 2021 08:47:20 +0000
Message-ID: <114065.rc596655136@nixpkgs.nixlore.dev>
In-Reply-To: <114065.patch.9876b66d7b59@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev> <114065.patch.9876b66d7b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#discussion_r596655136
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13540,10 +13540,10 @@ let
> [...]
>      pname = "Mojolicious-Plugin-AssetPack";
> -    version = "2.10";
> +    version = "2.11";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-AssetPack-2.10.tar.gz";
> -      sha256 = "0jfspr0mrb8f9p89d01ri7ci0dazrg341sbyd1khppxxwviip378";
> +      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-AssetPack-2.11.tar.gz";
> +      sha256 = "1dd2xaayk23nlizk06axbkmpmx9b3whivl1fply9cr7anxjf6w5s";

```suggestion
      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-Plugin-AssetPack-2.13.tar.gz"";
      sha256 = "1254yy70c7wv3p64pjyxc2h1p9czs65jm6lzl42qmn1x19i8fggj";
```
