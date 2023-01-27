From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Fri, 27 Jan 2023 15:35:06 +0000
Message-ID: <210477.rc1089100005@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088888526@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088888526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1089100005
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/qt5platform-plugins/default.nix b/pkgs/desktops/deepin/library/qt5platform-plugins/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, pkg-config
> +, qtbase
> +, qtx11extras
> +, wrapQtAppsHook
> +, mtdev
> +, cairo
> +, xorg
> +, waylandSupport ? false

The adaptation of DDE to wanyland is not complete yet，Arch also disables this option : https://github.com/archlinux/svntogit-community/blob/27fead70b2c5388907ce5ac4eeaf413bfc8f7ffd/trunk/PKGBUILD#L25
