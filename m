From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Tue, 08 Nov 2022 12:37:08 +0000
Message-ID: <200157.rc1016579360@nixpkgs.nixlore.dev>
In-Reply-To: <200157.rc1016505365@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev> <200157.rc1016505365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#discussion_r1016579360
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

the official list is [here](https://github.com/sonic2kk/steamtinkerlaunch/wiki/Installation#dependencies-1). I confirmed most all are actually used in the script, and the list is missing a few basic things (grep, sed, etc.) that I think they just assumed would be in any distro. however, if you would like the list pared back to bare minimum, let me know.
