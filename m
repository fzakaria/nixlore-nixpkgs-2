From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 09:34:58 +0000
Message-ID: <254149.rc1320526293@nixpkgs.nixlore.dev>
In-Reply-To: <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320526293
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -217,14 +217,64 @@ rec {
> [...]
> +          "300"   = "Light";
> +          regular = "Regular";
> +          "500"   = "Medium";
> +          "600"   = "SemiBold";
> +          "700"   = "Bold";
> +        };
> +        fileHashes = {
> +          "NotoEmoji-Bold.ttf"     = "ce426e27c6254eb515fb6f301c8aa7cb7c90be3bd9a843c6e165d899a2dc63c0";

Please convert the hashes to SRI using `nix hash to-sri --type sha256`:
