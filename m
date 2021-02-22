From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.11-60 -> 6.9.12-1
Date: Mon, 22 Feb 2021 18:06:16 +0000
Message-ID: <113998.rc580468055@nixpkgs.nixlore.dev>
In-Reply-To: <113998.rc580439923@nixpkgs.nixlore.dev>
References: <113998@nixpkgs.nixlore.dev> <113998.rc580439923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113998#discussion_r580468055
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -77,7 +77,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    homepage = "http://www.imagemagick.org/";
> +    homepage = "https://legacy.imagemagick.org/";
> +    changelog = "https://legacy.imagemagick.org/script/changelog.php";

https://imagemagick.org/ is for version 7, https://legacy.imagemagick.org/ for version 6
