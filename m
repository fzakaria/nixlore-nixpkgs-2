From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image_optim: add oxipng, fix optional workers
Date: Thu, 05 Jan 2023 14:00:04 +0000
Message-ID: <178368.rc1062503270@nixpkgs.nixlore.dev>
In-Reply-To: <178368.patch.96c41775f044@nixpkgs.nixlore.dev>
References: <178368@nixpkgs.nixlore.dev> <178368.patch.96c41775f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178368#discussion_r1062503270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/image_optim/default.nix b/pkgs/applications/graphics/image_optim/default.nix
> @@ -39,13 +55,14 @@ bundlerApp {
> [...]
> +      --add-flags "${lib.concatStringsSep " " disabledWorkersFlags}"
>    '';
>  
>    passthru.updateScript = bundlerUpdateScript "image_optim";
>  
>    meta = with lib; {
> -    description = "Command line tool and ruby interface to optimize (lossless compress, optionally lossy) jpeg, png, gif and svg images using external utilities (advpng, gifsicle, jhead, jpeg-recompress, jpegoptim, jpegrescan, jpegtran, optipng, pngcrush, pngout, pngquant, svgo)";
> +    description = "Command line tool and ruby interface to optimize (lossless compress, optionally lossy) jpeg, png, gif and svg images using external utilities (advpng, gifsicle, jhead, jpeg-recompress, jpegoptim, jpegrescan, jpegtran, optipng, oxipng, pngcrush, pngout, pngquant, svgo)";

Please split this into longDescription
