From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20210326_dd77f71 -> 2.4pre20210503_6d2553a; hydra-unstable: 2021-03-29 -> 2021-05-03
Date: Tue, 04 May 2021 21:42:11 +0000
Message-ID: <121739.rc626129601@nixpkgs.nixlore.dev>
In-Reply-To: <121739.rc626127071@nixpkgs.nixlore.dev>
References: <121739@nixpkgs.nixlore.dev> <121739.rc626127071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121739#discussion_r626129601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3842,6 +3856,33 @@ let
> [...]
> +    version = "0.003";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEONT/Crypt-Passphrase-0.003.tar.gz";
> +      sha256 = "685aa090f8179a86d6896212ccf8ccfde7a79cce857199bb14e2277a10d240ad";
> +    };
> +    meta = {
> +      description = "A module for managing passwords in a cryptographically agile manner";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];

Hmm it's kinda weird that my `nix-build` only caught this for one package oO
Will fix it :)
