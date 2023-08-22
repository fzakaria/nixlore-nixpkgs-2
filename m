From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] junicode: 1.003 -> 2.200
Date: Tue, 22 Aug 2023 13:34:11 +0000
Message-ID: <250525.rc1301658887@nixpkgs.nixlore.dev>
In-Reply-To: <250525.patch.efb9f909d610@nixpkgs.nixlore.dev>
References: <250525@nixpkgs.nixlore.dev> <250525.patch.efb9f909d610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250525#discussion_r1301658887
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -65,10 +65,13 @@ in
>        cp -r lib-satysfi/dist/ $out/share/satysfi/
>        cp -r \
>          ${ipaexfont}/share/fonts/opentype/* \
> -        ${junicode}/share/fonts/junicode-ttf/* \
>          ${lmodern}/share/fonts/opentype/public/lm/* \
>          ${lmmath}/share/fonts/opentype/latinmodern-math.otf \
>          $out/share/satysfi/dist/fonts
> +      cp ${junicode}/share/fonts/truetype/Junicode-{Bold,BoldItalic,Italic}.ttf \

This line could probably stay part of the previous `cp`
