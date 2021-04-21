From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcs: init at unstable-2021-04-07
Date: Wed, 21 Apr 2021 17:15:06 +0000
Message-ID: <120007.rc617735433@nixpkgs.nixlore.dev>
In-Reply-To: <120007.rc617119620@nixpkgs.nixlore.dev>
References: <120007@nixpkgs.nixlore.dev> <120007.rc617119620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120007#discussion_r617735433
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4481,6 +4481,19 @@ let
> [...]
> +    version = "0.01";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PM/PMICHAUX/CSS-Minifier-0.01.tar.gz";
> +      sha256 = "0Kk0m46LfoOrcM+IVM+7Qv8pwfbHyCmPIlfdIaoMf+8=";
> +    };
> +    meta = {
> +      description = "Perl extension for minifying CSS";
> +      license = lib.licenses.artistic1;

It looks like some / most packages in here don't have maintainers, so I figured that was the norm -- happy to add us if that's not the case, however.
