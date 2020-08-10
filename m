From: "ptrhlm" <ptrhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanji-stroke-order-font: 4.002 -> 4.003
Date: Mon, 10 Aug 2020 20:59:23 +0000
Message-ID: <94747.rc468182554@nixpkgs.nixlore.dev>
In-Reply-To: <94747.rc465906041@nixpkgs.nixlore.dev>
References: <94747@nixpkgs.nixlore.dev> <94747.rc465906041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94747#discussion_r468182554
X-GitHub-Login: ptrhlm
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

Thank you for your suggestions. I've changed source URL to the Debian mirror.
