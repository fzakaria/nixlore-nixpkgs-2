From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Mon, 26 Oct 2020 01:25:23 +0000
Message-ID: <101569.rc511679520@nixpkgs.nixlore.dev>
In-Reply-To: <101569.patch.852d2a3af955@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.patch.852d2a3af955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511679520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/4.0.nix b/pkgs/development/libraries/gegl/4.0.nix
> @@ -120,8 +120,8 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Graph-based image processing framework";
> -    homepage = "http://www.gegl.org";
> -    license = licenses.gpl3;
> +    homepage = "https://www.gegl.org";
> +    license = licenses.gpl3Plus;

Looks like it is actually `lgpl3Plus`: https://gitlab.gnome.org/GNOME/gegl/-/commit/6609e9b8e1a5f8fd8d06de6109f45a8e43c4f6a3
