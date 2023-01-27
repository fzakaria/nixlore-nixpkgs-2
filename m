From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Fri, 27 Jan 2023 22:49:52 +0000
Message-ID: <210477.rc1089523979@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1088888526@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1088888526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1089523979
X-GitHub-Login: SuperSandro2000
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

Maybe we should add a comment explaining this
