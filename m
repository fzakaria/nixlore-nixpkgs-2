From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk patch backports
Date: Fri, 13 May 2022 21:06:53 +0000
Message-ID: <172925.rc872839159@nixpkgs.nixlore.dev>
In-Reply-To: <172925.patch.20c371f91e48@nixpkgs.nixlore.dev>
References: <172925@nixpkgs.nixlore.dev> <172925.patch.20c371f91e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172925#discussion_r872839159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -71,8 +71,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    src = fetchurl {
> -    url = "mirror://gnome/sources/gtk+/${lib.versions.majorMinor version}/gtk+-${version}.tar.xz";
> -    sha256 = "sha256-WIsGUi4l0VeemJtvnYob2/L+E83gGgTpBP80aiJeeAE=";
> +    url = "https://gitlab.gnome.org/GNOME/gtk/-/archive/9d1d2f0a6643570274121fc1473e46a6edc2e32d/gtk-9d1d2f0a6643570274121fc1473e46a6edc2e32d.tar.gz";

This is an auto-generated archive so it needs to be fetched using `fetchzip` (or `fetchgit`).
