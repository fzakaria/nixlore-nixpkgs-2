From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 16:43:58 +0000
Message-ID: <189397.rc961854771@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961854771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-logs/default.nix b/pkgs/desktops/gnome/apps/gnome-logs/default.nix
> @@ -41,10 +41,10 @@ stdenv.mkDerivation rec {
>      libxslt
>      docbook_xsl
>      docbook_xml_dtd_43
> +    glib
>    ];
>  
>    buildInputs = [
> -    glib

Should be here as well, do not rely on propagation: https://gitlab.gnome.org/GNOME/gnome-logs/-/blob/e0a8ab855f4ea318f2d2c5dfb1b314ac2702c987/meson.build#L64
