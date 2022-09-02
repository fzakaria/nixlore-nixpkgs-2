From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 18:19:59 +0000
Message-ID: <189397.rc961914085@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961866087@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961866087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961914085
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkg-config meson ninja python3 ];
> +  nativeBuildInputs = [ pkg-config meson ninja python3 glib gdk-pixbuf ];

Hmm, might be nice to mention that it is for `gdk-pixbuf-pixdata` in a comment, it is pretty rare so might be accidentally removed otherwise.
