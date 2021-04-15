From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Thu, 15 Apr 2021 16:20:17 +0000
Message-ID: <115552.rc614212414@nixpkgs.nixlore.dev>
In-Reply-To: <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r614212414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,40 +1,99 @@
> [...]
> -    "--with-default-font-path=${defaultFontPath}"
> -    "--with-xkb-bin-directory=${xkbcomp}/bin"
> -    "--with-xkb-path=${xkeyboard_config}/etc/X11/xkb"
> -    "--with-xkb-output=$(out)/share/X11/xkb/compiled"
> +  pname = "xwayland";
> +  version = "21.1.1";
> +  src = fetchurl {
> +    url = "https://xorg.freedesktop.org/archive/individual/xserver/${pname}-${version}.tar.xz";

Can this use mirror://xorg?
