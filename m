From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Mon, 26 Sep 2022 09:01:41 +0000
Message-ID: <170874.rc979748906@nixpkgs.nixlore.dev>
In-Reply-To: <170874.patch.3b4ec09e78e7@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev> <170874.patch.3b4ec09e78e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#discussion_r979748906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/overgrowth/default.nix b/pkgs/games/overgrowth/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  hardeningDisable = [ "format" ];
> +
> +  installPhase = ''
> +    install -D Overgrowth.bin.* $out/bin/overgrowth
> +    install -D $src/Projects/OGIcon.png\
> +      $out/share/icons/hicolor/1024x1024/apps/overgrowth.png
> +    install -D ${desktopItem}/share/applications/overgrowth.desktop \
> +      $out/share/applications/overgrowth.desktop

Please use copyDesktopItems instead
