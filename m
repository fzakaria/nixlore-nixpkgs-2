From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at 1.3.0
Date: Sat, 20 Nov 2021 19:57:47 +0000
Message-ID: <146421.rc753708755@nixpkgs.nixlore.dev>
In-Reply-To: <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
References: <146421@nixpkgs.nixlore.dev> <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146421#discussion_r753708755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polar/default.nix b/pkgs/applications/blockchains/polar/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +, atk, gdk-pixbuf, gtk3, cups, nspr, nss, libpng, libnotify, libgcrypt
> +, systemd, fontconfig, dbus, ffmpeg, at-spi2-atk
> +, at-spi2-core, mesa, libxkbcommon }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "polar";
> +  version = "1.3.0";
> +  name = "${pname}-${version}";

```suggestion
```
this is done automatically
