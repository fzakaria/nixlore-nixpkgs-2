From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Wed, 17 Feb 2021 00:48:17 +0000
Message-ID: <113307.rc577241764@nixpkgs.nixlore.dev>
In-Reply-To: <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev> <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#discussion_r577241764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    xorg.libXtst
> +    xorg.libxcb
> +  ];
> +
> +in
> +
> +stdenv.mkDerivation {
> +  inherit buildInputs pname version;

```suggestion
  pname = "authy";
  version = "1.8.3";
  rev = "5";

  buildInputs = [
    alsaLib
    at-spi2-atk
    at-spi2-core
    atk
    cairo
    cups
    dbus
    expat
    gdk-pixbuf
    glib
    gtk3
    libappindicator-gtk3
    libdbusmenu-gtk3
    libuuid
    nspr
    nss
    pango
    stdenv.cc.cc
    systemd
    xorg.libX11
    xorg.libXScrnSaver
    xorg.libXcomposite
    xorg.libXcursor
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXi
    xorg.libXrandr
    xorg.libXrender
    xorg.libXtst
    xorg.libxcb
  ];
```
