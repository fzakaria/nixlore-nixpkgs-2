From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanji-stroke-order-font: 4.002 -> 4.003
Date: Wed, 05 Aug 2020 23:41:51 +0000
Message-ID: <94747.rc466063348@nixpkgs.nixlore.dev>
In-Reply-To: <94747.rc465906041@nixpkgs.nixlore.dev>
References: <94747@nixpkgs.nixlore.dev> <94747.rc465906041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94747#discussion_r466063348
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanji-stroke-order-font/default.nix b/pkgs/data/fonts/kanji-stroke-order-font/default.nix
> @@ -1,19 +1,19 @@
> [...]
>  let
> -  version = "4.002";
> +  version = "4.003";
>  in fetchzip {
>    name = "kanji-stroke-order-font-${version}";
>  
> -  url = "https://sites.google.com/site/nihilistorguk/KanjiStrokeOrders_v${version}.zip?attredirects=0";
> +  url = "https://drive.google.com/uc?export=download&id=1gd5vUzwgfUSggn8ZbEG2m03x3bbwYPfL";

I think you could use the Debian mirror https://salsa.debian.org/fonts-team/fonts-kanjistrokeorders
