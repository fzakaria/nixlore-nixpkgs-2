From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanji-stroke-order-font: 4.002 -> 4.003
Date: Wed, 05 Aug 2020 20:25:22 +0000
Message-ID: <94747.rc465983122@nixpkgs.nixlore.dev>
In-Reply-To: <94747.rc465906041@nixpkgs.nixlore.dev>
References: <94747@nixpkgs.nixlore.dev> <94747.rc465906041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94747#discussion_r465983122
X-GitHub-Login: xeji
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

It would be better to have a stable and version-controlled source instead of a google drive link that could disappear anytime. If there is no official source repository, maybe you would like to mirror this in a github repo?
