From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 09:36:41 +0000
Message-ID: <254149.rc1320526614@nixpkgs.nixlore.dev>
In-Reply-To: <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320526614
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -217,14 +217,64 @@ rec {
> [...]
> +          install -D $src $out/share/fonts/noto/$(stripHash $src)
> +        done
> +      '';
> +
> +      meta = with lib; {
> +        description = "Monochrome emoji font";
> +        homepage = "https://fonts.google.com/noto/specimen/Noto+Emoji";
> +        license = with licenses; [ ofl ];

```suggestion
        license = licenses.ofl;
```
