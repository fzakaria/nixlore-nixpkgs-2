From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Fri, 16 Apr 2021 04:33:03 +0000
Message-ID: <115552.rc614553122@nixpkgs.nixlore.dev>
In-Reply-To: <115552.rc614212414@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.rc614212414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r614553122
X-GitHub-Login: Emantor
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

Yes, fixed.
