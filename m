From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Sun, 13 Nov 2022 21:33:56 +0000
Message-ID: <200157.rc1020967367@nixpkgs.nixlore.dev>
In-Reply-To: <200157.rc1016505365@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev> <200157.rc1016505365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#discussion_r1020967367
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +      wine
> +      winetricks
> +      xdg-utils
> +      xdotool
> +      xorg.xprop
> +      xorg.xrandr
> +      xorg.xwininfo
> +      yad

what is the canonical way to pin optional dependencies, a second package called `steamtinkerlaunch-full`?
