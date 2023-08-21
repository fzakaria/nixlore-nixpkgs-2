From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] junicode: 1.003 -> 2.200
Date: Mon, 21 Aug 2023 10:11:43 +0000
Message-ID: <250525.rc1299908324@nixpkgs.nixlore.dev>
In-Reply-To: <250525.patch.efb9f909d610@nixpkgs.nixlore.dev>
References: <250525@nixpkgs.nixlore.dev> <250525.patch.efb9f909d610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250525#discussion_r1299908324
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -65,10 +65,13 @@ in
> [...]
> -        ${junicode}/share/fonts/junicode-ttf/* \
>          ${lmodern}/share/fonts/opentype/public/lm/* \
>          ${lmmath}/share/fonts/opentype/latinmodern-math.otf \
>          $out/share/satysfi/dist/fonts
> +      cp ${junicode}/share/fonts/truetype/Junicode-{Bold,BoldItalic,Italic}.ttf \
> +        $out/share/satysfi/dist/fonts/
> +      cp ${junicode}/share/fonts/truetype/Junicode-Regular.ttf \
> +        $out/share/satysfi/dist/fonts/Junicode.ttf

@mt-caret @marsam
Would appreciate your thoughts on SATySFi changes.
