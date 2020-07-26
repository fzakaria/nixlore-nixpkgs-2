From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dicts: add support for Danish dictionary
Date: Sun, 26 Jul 2020 12:06:23 +0000
Message-ID: <93651.rc460519156@nixpkgs.nixlore.dev>
In-Reply-To: <93651.patch.472a5f689a7f@nixpkgs.nixlore.dev>
References: <93651@nixpkgs.nixlore.dev> <93651.patch.472a5f689a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93651#discussion_r460519156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -754,4 +753,33 @@ in rec {
> [...]
> +    version = "2.5.137";
> +
> +    src = fetchurl {
> +      url = "https://stavekontrolden.dk/dictionaries/da_DK/da_DK-${version}.oxt";
> +      sha256 = "16y0smkg1mq0133r1fbw5ak6s2xw39281knk5ivhanakayq789qx";
> +    };
> +
> +    shortName ='da-dk';

This should be in double quotes not apostrophes, Nix does not support single apostrophe strings.
