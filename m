From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add kerberos authentication
Date: Wed, 12 Jul 2023 00:50:18 +0000
Message-ID: <239594.rc1260432577@nixpkgs.nixlore.dev>
In-Reply-To: <239594.patch.9115395261bf@nixpkgs.nixlore.dev>
References: <239594@nixpkgs.nixlore.dev> <239594.patch.9115395261bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239594#discussion_r1260432577
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -68,12 +69,11 @@ let
> [...]
> -    libXext libXfixes libXi libXrandr libXrender libxshmfence
> -    libXtst libuuid mesa nspr nss pango pipewire udev wayland
> -    xorg.libxcb zlib snappy
> +    alsa-lib at-spi2-atk at-spi2-core atk cairo cups dbus expat fontconfig
> +    freetype gdk-pixbuf glib gtk3 libGL libX11 libXScrnSaver libXcomposite
> +    libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender
> +    libXtst libdrm libkrb5 libuuid libxkbcommon libxshmfence mesa nspr
> +    nss pango pipewire snappy udev wayland xorg.libxcb zlib

May you drop this part to minimize the diff? (Or move it into its own commit)
