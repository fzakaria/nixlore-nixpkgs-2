From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Wed, 04 Aug 2021 13:17:20 +0000
Message-ID: <130561.rc682605912@nixpkgs.nixlore.dev>
In-Reply-To: <130561.rc682597144@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.rc682597144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r682605912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ln -s $out/lib/node_modules/deltachat-desktop/build/icon.png \
> +      $out/share/icons/hicolor/scalable/apps/deltachat.png
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/deltachat \
> +      --add-flags $out/lib/node_modules/deltachat-desktop
> +  '';
> +
> +  desktopItems = lib.singleton (makeDesktopItem {

Why not? That is the default example that is used everywhere.
