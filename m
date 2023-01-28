From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Sat, 28 Jan 2023 05:59:49 +0000
Message-ID: <210477.rc1089652499@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088888526@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088888526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1089652499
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

By the way, wayland support in deepin may be complete by the end of this year
