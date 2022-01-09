From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 06:55:04 +0000
Message-ID: <154051.rc780742234@nixpkgs.nixlore.dev>
In-Reply-To: <154051.rc780720056@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.rc780720056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780742234
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -23,34 +24,43 @@ in mkDerivation rec {
> [...]
> +    terminal = "false";
> +  };
>  
>    postInstall = ''
> -    install -Dm644 ../launcher/resources/multimc/scalable/multimc.svg $out/share/pixmaps/multimc.svg
> -    install -Dm755 ../launcher/package/linux/multimc.desktop $out/share/applications/multimc.desktop
> +    install -Dm644 ../launcher/resources/multimc/scalable/launcher.svg $out/share/pixmaps/polymc.svg
> +    install -Dm755 ${desktopItem}/share/applications/polymc.desktop $out/share/applications/polymc.desktop

done
