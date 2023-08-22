From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] junicode: 1.003 -> 2.200
Date: Tue, 22 Aug 2023 15:48:29 +0000
Message-ID: <250525.rc1301851606@nixpkgs.nixlore.dev>
In-Reply-To: <250525.rc1301657494@nixpkgs.nixlore.dev>
References: <250525@nixpkgs.nixlore.dev> <250525.rc1301657494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250525#discussion_r1301851606
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
> @@ -1,24 +1,19 @@
> [...]
> -    mkdir -p $out_ttf
> -    cp legacy/*.ttf $out_ttf
> -
> -    runHook postInstall
> +    install -Dt $out/share/fonts/truetype TTF/*.ttf VAR/*.ttf
> +    install -Dt $out/share/fonts/opentype OTF/*.otf
> +    install -Dt $out/share/fonts/woff2 WOFF2/*.woff2
> +    install -Dt $out/share/doc/${pname}-${version} docs/*.pdf

Fixed
