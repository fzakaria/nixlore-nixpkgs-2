From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Fri, 14 Jan 2022 09:59:47 +0000
Message-ID: <145767.rc784711361@nixpkgs.nixlore.dev>
In-Reply-To: <145767.patch.bd8132ac625d@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev> <145767.patch.bd8132ac625d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#discussion_r784711361
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -61,6 +60,44 @@ let
> [...]
> +        install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${typeface}/Variable/OTC/*.otf.ttc
> +      '';
> +
> +      meta = with lib; {
> +        description = "Beautiful and free fonts for CJK languages";
> +        homepage = "https://www.google.com/get/noto/help/cjk/";
> +        longDescription =
> +        ''

```suggestion
        longDescription = ''
```
