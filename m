From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20210326_dd77f71 -> 2.4pre20210503_6d2553a; hydra-unstable: 2021-03-29 -> 2021-05-03
Date: Tue, 04 May 2021 21:39:18 +0000
Message-ID: <121739.rc626127169@nixpkgs.nixlore.dev>
In-Reply-To: <121739.patch.3f10b5ee66cd@nixpkgs.nixlore.dev>
References: <121739@nixpkgs.nixlore.dev> <121739.patch.3f10b5ee66cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121739#discussion_r626127169
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17737,6 +17778,19 @@ let
> [...]
> +    version = "0.321";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/F/FR/FRACTAL/String-Compare-ConstantTime-0.321.tar.gz";
> +      sha256 = "0b26ba2b121d8004425d4485d1d46f59001c83763aa26624dff6220d7735d7f7";
> +    };
> +    meta = {
> +      description = "Timing side-channel protected string compare";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];

And here.
