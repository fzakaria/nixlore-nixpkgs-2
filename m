From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dicts: add support for Danish dictionary
Date: Sun, 26 Jul 2020 17:33:15 +0000
Message-ID: <93651.rc460553310@nixpkgs.nixlore.dev>
In-Reply-To: <93651.rc460519055@nixpkgs.nixlore.dev>
References: <93651@nixpkgs.nixlore.dev> <93651.rc460519055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93651#discussion_r460553310
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -754,4 +753,33 @@ in rec {
> [...]
> +    unpackCmd = ''
> +      unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile} -d ${dictFileName}
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      description = "Hunspell dictionary for Danish (Denmark) from Stavekontrolden";
> +      homepage = "https://stavekontrolden.dk";
> +      license = with stdenv.lib.licenses; [ gpl2 lgpl21 mpl11 ];

You're right. Only checked the license file in the first place.
