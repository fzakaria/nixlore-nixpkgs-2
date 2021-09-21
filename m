From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Tue, 21 Sep 2021 19:03:51 +0000
Message-ID: <131891.rc713338655@nixpkgs.nixlore.dev>
In-Reply-To: <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r713338655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -70,6 +72,7 @@ mkYarnPackage rec {
>        mkdir -p "$out/share/icons/hicolor/$(basename $icon .png)/apps"
>        ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png)/apps/element.png"
>      done
> +    makeicns -in $out/share/element/electron/build/icons/512x512.png -out $out/share/element/electron/build/icons/element.icns

This wont work on linux.
