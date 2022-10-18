From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gjs: add darwin support
Date: Tue, 18 Oct 2022 06:17:46 +0000
Message-ID: <196452.rc997760241@nixpkgs.nixlore.dev>
In-Reply-To: <196452.rc997481062@nixpkgs.nixlore.dev>
References: <196452@nixpkgs.nixlore.dev> <196452.rc997481062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196452#discussion_r997760241
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-weather/default.nix b/pkgs/desktops/gnome/apps/gnome-weather/default.nix
> @@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
>  
>      chmod +x meson_post_install.py
>      patchShebangs meson_post_install.py
> +    substituteInPlace meson_post_install.py \
> +      --replace gtk-update-icon-cache gtk4-update-icon-cache

Done.
