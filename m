From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Thu, 13 Jul 2023 07:24:04 +0000
Message-ID: <242439.rc1262129096@nixpkgs.nixlore.dev>
In-Reply-To: <242439.rc1261686783@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev> <242439.rc1261686783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#discussion_r1262129096
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/volare/default.nix b/pkgs/applications/window-managers/volare/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ;
> +
> +  preInstall = ''
> +    sed -i "s|#\!/usr/bin/env python3|#\!${python3}/bin/python3|" ../meson_volare_rename.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tiling, tabbed wayland compositor (based on Sway)";

I'll change it to "other tiling compositors such as Sway" to make it more explicit, but the `longDescription` already explains what it changes :)
