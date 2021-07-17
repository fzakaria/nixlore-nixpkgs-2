From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] totem-pl-parser: support cross-compilation
Date: Sat, 17 Jul 2021 20:59:07 +0000
Message-ID: <130479.rc671743083@nixpkgs.nixlore.dev>
In-Reply-To: <130479.rc671741324@nixpkgs.nixlore.dev>
References: <130479@nixpkgs.nixlore.dev> <130479.rc671741324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130479#discussion_r671743083
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/totem-pl-parser/default.nix b/pkgs/development/libraries/totem-pl-parser/default.nix
> @@ -17,7 +17,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ meson ninja pkg-config gettext gobject-introspection ];
> -  buildInputs = [ libxml2 ];
> +  buildInputs = [ libxml2 glib ];

I've set strictDeps and updated accordingly.
