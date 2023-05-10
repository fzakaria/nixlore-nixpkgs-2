From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shantell-sans: init at 1.008
Date: Wed, 10 May 2023 17:09:48 +0000
Message-ID: <231059.rc1190193552@nixpkgs.nixlore.dev>
In-Reply-To: <231059.patch.de7a50fb865e@nixpkgs.nixlore.dev>
References: <231059@nixpkgs.nixlore.dev> <231059.patch.de7a50fb865e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231059#discussion_r1190193552
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mv Static $out/share/fonts/opentype
> +    mv *.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Shantell Sans, from Shantell Martin, is a marker-style font built for creative expression, typographic play, and animation.";

```suggestion
    description = "A marker-style font built for creative expression, typographic play, and animation.";
```
