From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CiscoIPPhone: init at 0.05
Date: Thu, 09 Jul 2020 08:57:51 +0000
Message-ID: <92758.rc452068728@nixpkgs.nixlore.dev>
In-Reply-To: <92758.patch.761851beb482@nixpkgs.nixlore.dev>
References: <92758@nixpkgs.nixlore.dev> <92758.patch.761851beb482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92758#discussion_r452068728
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -2322,6 +2322,18 @@ let
> [...]
> +    pname = "Cisco-IPPhone";
> +    version = "0.05";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/M/MR/MRPALMER/Cisco-IPPhone-0.05.tar.gz";
> +      sha256 = "b03ca263f8f41a6ec545c5393213a3146d36bd45335ade99af51dd42ab6ee16d";
> +    };
> +    meta = {
> +      license = "unknown";

```suggestion
      description = "Package for creating Cisco IPPhone XML objects";
      license = with stdenv.lib.licenses; [ artistic1 ];
```
