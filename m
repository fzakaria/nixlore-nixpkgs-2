From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ecwolf: better code style for meta.broken, fix GTK game selector
Date: Fri, 27 Jan 2023 01:39:14 +0000
Message-ID: <212871.rc1088505790@nixpkgs.nixlore.dev>
In-Reply-To: <212871.patch.78ee69df5fcd@nixpkgs.nixlore.dev>
References: <212871@nixpkgs.nixlore.dev> <212871.patch.78ee69df5fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212871#discussion_r1088505790
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
> @@ -61,11 +61,13 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
>      description = "Enhanched SDL-based port of Wolfenstein 3D for various platforms";
>      homepage = "https://maniacsvault.net/ecwolf/";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ sander ];
>      platforms = platforms.all;
> +

nitpick: no need to add a newline here.
