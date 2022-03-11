From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Fri, 11 Mar 2022 17:50:14 +0000
Message-ID: <163583.rc824942378@nixpkgs.nixlore.dev>
In-Reply-To: <163583.rc824907288@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.rc824907288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r824942378
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/16x16/apps
> +    mkdir -p $out/share/icons/hicolor/32x32/apps
> +    mkdir -p $out/share/icons/hicolor/64x64/apps
> +    mkdir -p $out/share/icons/hicolor/512x512/apps
> +    cp art/icon16.png $out/share/icons/hicolor/16x16/apps/funkin.png
> +    cp art/icon32.png $out/share/icons/hicolor/32x32/apps/funkin.png
> +    cp art/icon64.png $out/share/icons/hicolor/64x64/apps/funkin.png
> +    # the size of the icon is actually 600x600 px

> not sure adding imagemagick for a single icon is a good idea

only in `nativeBuildInputs` not in propagated
