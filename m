From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sun, 06 Dec 2020 08:52:18 +0000
Message-ID: <105970.rc536991223@nixpkgs.nixlore.dev>
In-Reply-To: <105970.rc536830754@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.rc536830754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536991223
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libevdev freetype libinput
> +    pixman libxkbcommon libdrm
> +    libjpeg libpng
> +    libGL mesa
> +    libcap xcbutilerrors xcbutilwm libxml2
> +  ];
> +  mesonFlags = [
> +    "-Duse_system_wlroots=disabled"

Can't the system version and the version wayfire uses aren't compatible fails to build the packages.
