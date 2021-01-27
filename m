From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcode: build on darwin
Date: Wed, 27 Jan 2021 16:18:19 +0000
Message-ID: <110946.rc565442979@nixpkgs.nixlore.dev>
In-Reply-To: <110946.rc565433757@nixpkgs.nixlore.dev>
References: <110946@nixpkgs.nixlore.dev> <110946.rc565433757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110946#discussion_r565442979
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/qrcode/default.nix b/pkgs/tools/graphics/qrcode/default.nix
> @@ -13,6 +13,8 @@ stdenv.mkDerivation {
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error=unused-result";
>  
> +  makeFlags = [ "CC=cc" ];

Thanks @Mic92 ; I've incorporated the change and added you as co-author (if you don't mind).
