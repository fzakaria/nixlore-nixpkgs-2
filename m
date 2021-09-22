From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: init at 2.0.0
Date: Wed, 22 Sep 2021 20:51:48 +0000
Message-ID: <138963.rc714301974@nixpkgs.nixlore.dev>
In-Reply-To: <138963.patch.63c3676fcfce@nixpkgs.nixlore.dev>
References: <138963@nixpkgs.nixlore.dev> <138963.patch.63c3676fcfce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138963#discussion_r714301974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sharedown/default.nix b/pkgs/tools/misc/sharedown/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    mkdir -p "$out/bin" "$out/share/Sharedown" "$out/share/applications" "$out/share/icons/hicolor/512x512/apps"
> +
> +    # Electron app
> +    cp -r *.js *.json sharedownlogo.png sharedown "${modules}/node_modules" "$out/share/Sharedown"
> +
> +    # Desktop Launcher
> +    cp "${desktopItem}/share/applications/Sharedown.desktop" "$out/share/applications/Sharedown.desktop"

Please use copyDesktopItems.
