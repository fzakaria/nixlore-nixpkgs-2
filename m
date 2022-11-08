From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Tue, 08 Nov 2022 11:40:29 +0000
Message-ID: <200157.rc1016505365@nixpkgs.nixlore.dev>
In-Reply-To: <200157.patch.5a04b35bd33d@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev> <200157.patch.5a04b35bd33d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#discussion_r1016505365
X-GitHub-Login: SuperSandro2000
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

Do we really need **all** of this including rsync, strace and gdb?
