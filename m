From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.libnet: fix Net/libnet.cfg determinism.
Date: Tue, 26 Oct 2021 11:15:27 +0000
Message-ID: <142876.rc736419611@nixpkgs.nixlore.dev>
In-Reply-To: <142876.patch.cd8ea6949cfc@nixpkgs.nixlore.dev>
References: <142876@nixpkgs.nixlore.dev> <142876.patch.cd8ea6949cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142876#discussion_r736419611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11776,6 +11776,13 @@ let
>        url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.12.tar.gz";
>        sha256 = "1px35q9qchzd7rxqldj87vbrall8v31blidhmh0d25d5hyq9lw25";
>      };
> +    patches = [
> +      (fetchpatch {
> +        name = "deterministic-libnet.cfg";
> +        url = "https://patch-diff.githubusercontent.com/raw/steve-m-hay/perl-libnet/pull/44.patch";

```suggestion
        url = "https://github.com/steve-m-hay/perl-libnet/commit/7d076c4352f67ee4ed64092cfad3963a2321bd53.patch";
```
