From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngquant: 2.12.5 -> 2.14.1
Date: Sun, 02 May 2021 11:31:35 +0000
Message-ID: <121470.rc624679247@nixpkgs.nixlore.dev>
In-Reply-To: <121470.patch.32ea92d807f5@nixpkgs.nixlore.dev>
References: <121470@nixpkgs.nixlore.dev> <121470.patch.32ea92d807f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121470#discussion_r624679247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngquant/default.nix b/pkgs/tools/graphics/pngquant/default.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://pngquant.org/";
>      description = "A tool to convert 24/32-bit RGBA PNGs to 8-bit palette with alpha channel preserved";
> +    changelog = "https://github.com/kornelski/pngquant/raw/${version}/CHANGELOG";
>      platforms = platforms.unix;
>      license = licenses.gpl3;

```suggestion
    license = with licenses [ gpl3Plus hpnd bsd2 ];
```
