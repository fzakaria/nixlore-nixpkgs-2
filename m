From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.HTTPTinyCache: init at 0.002
Date: Wed, 09 Dec 2020 02:26:18 +0000
Message-ID: <106291.rc538956124@nixpkgs.nixlore.dev>
In-Reply-To: <106291.patch.2fc7e6ffab01@nixpkgs.nixlore.dev>
References: <106291@nixpkgs.nixlore.dev> <106291.patch.2fc7e6ffab01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106291#discussion_r538956124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9884,6 +9900,22 @@ let
>       };
>    };
>  
> +  HTTPTinyCache = buildPerlPackage {
> +    pname = "HTTP-Tiny-Cache";
> +    version = "0.002";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/HTTP-Tiny-Cache-0.002.tar.gz";

```suggestion
  HTTPTinyCache = buildPerlPackage red {
    pname = "HTTP-Tiny-Cache";
    version = "0.002";
    src = fetchurl {
      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/HTTP-Tiny-Cache-${version}.tar.gz";
```
