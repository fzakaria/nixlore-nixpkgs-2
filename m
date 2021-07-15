From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Thu, 15 Jul 2021 20:07:03 +0000
Message-ID: <130105.rc670771110@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r670771110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, alsa-lib, at-spi2-atk, at-spi2-core, atk, cairo, cups, dbus, expat, fontconfig
> +, freetype, gdk-pixbuf, glib, gtk3, libcxx, libdrm, libnotify, libpulseaudio, libuuid
> +, libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
> +, libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence
> +, mesa, nspr, nss, pango, systemd, libappindicator-gtk3, libdbusmenu
> +, fetchurl
> +}:
> +stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
