From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Mon, 08 Nov 2021 20:26:19 +0000
Message-ID: <131891.rc745067499@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc713338655@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc713338655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r745067499
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -70,6 +72,7 @@ mkYarnPackage rec {
>        mkdir -p "$out/share/icons/hicolor/$(basename $icon .png)/apps"
>        ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png)/apps/element.png"
>      done
> +    makeicns -in $out/share/element/electron/build/icons/512x512.png -out $out/share/element/electron/build/icons/element.icns

Good point.  That's now fixed.  Thanks!
