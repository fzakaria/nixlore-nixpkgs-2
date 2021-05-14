From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Install the wallpapers by default and use them on NixOS
Date: Fri, 14 May 2021 14:44:01 +0000
Message-ID: <122995.rc632578112@nixpkgs.nixlore.dev>
In-Reply-To: <122995.rc632577399@nixpkgs.nixlore.dev>
References: <122995@nixpkgs.nixlore.dev> <122995.rc632577399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122995#discussion_r632578112
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -44,7 +47,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Ddefault-wallpaper=false"

FWIW Arch installs them by default so I guess this should actually be fine: https://archlinux.org/packages/community/x86_64/sway/
