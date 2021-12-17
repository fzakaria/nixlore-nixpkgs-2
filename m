From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Fri, 17 Dec 2021 17:24:08 +0000
Message-ID: <145767.rc771564328@nixpkgs.nixlore.dev>
In-Reply-To: <145767.rc771015769@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev> <145767.rc771015769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#discussion_r771564328
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -61,6 +60,43 @@ let
> [...]
> +      '';
> +
> +      meta = with lib; {
> +        description = "Beautiful and free fonts for CJK languages";
> +        homepage = "https://www.google.com/get/noto/help/cjk/";
> +        longDescription =
> +        ''
> +          Noto Sans CJK is a sans serif typeface designed as an intermediate style

I changed it to `${typeface}`.
