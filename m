From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.11-60 -> 6.9.12-1
Date: Mon, 22 Feb 2021 17:28:17 +0000
Message-ID: <113998.rc580439923@nixpkgs.nixlore.dev>
In-Reply-To: <113998@nixpkgs.nixlore.dev>
References: <113998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113998#discussion_r580439923
X-GitHub-Login: SuperSandro2000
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

```suggestion
    homepage = "https://imagemagick.org/";
    changelog = "https://imagemagick.org/script/changelog.php";
```
