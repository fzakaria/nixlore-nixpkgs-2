From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: 784-october-preview -> 822-december-preview
Date: Fri, 07 May 2021 07:21:45 +0000
Message-ID: <121806.rc627985403@nixpkgs.nixlore.dev>
In-Reply-To: <121806.rc627913851@nixpkgs.nixlore.dev>
References: <121806@nixpkgs.nixlore.dev> <121806.rc627913851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121806#discussion_r627985403
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -35,25 +35,29 @@ let
> [...]
>    inherit version src;
>  
> -  hardeningDisable = [ "format" ];
> -  cmakeFlags = [ "-DCMAKE_INCLUDE_PATH=${cryptopp}/include/cryptopp" ];
> -
> +  # Fixes hardening
>    patches = [
>      (fetchpatch {

Is this better? I don't know when that PR gets merged and upstream's next version name isn't as predictable as x.y.z.

![Bildschirmfoto von 2021-05-07 09-14-47](https://user-images.githubusercontent.com/23431373/117412155-bd981700-af14-11eb-885d-ed8e7bd9894b.png)
