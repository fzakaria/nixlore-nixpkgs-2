From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20210326_dd77f71 -> 2.4pre20210503_6d2553a; hydra-unstable: 2021-03-29 -> 2021-05-03
Date: Tue, 04 May 2021 21:39:13 +0000
Message-ID: <121739.rc626127127@nixpkgs.nixlore.dev>
In-Reply-To: <121739.patch.3f10b5ee66cd@nixpkgs.nixlore.dev>
References: <121739@nixpkgs.nixlore.dev> <121739.patch.3f10b5ee66cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121739#discussion_r626127127
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3842,6 +3856,33 @@ let
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEONT/Crypt-Passphrase-Argon2-0.002.tar.gz";
> +      sha256 = "3906ff81697d13804ee21bd5ab78ffb1c4408b4822ce020e92ecf4737ba1f3a8";
> +    };
> +    propagatedBuildInputs = with perlPackages; [ CryptArgon2 CryptPassphrase ];
> +    meta = {
> +      description = "An Argon2 encoder for Crypt::Passphrase";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];

And here...
