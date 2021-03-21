From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamehub: init at 0.16.0-1
Date: Sun, 21 Mar 2021 23:02:49 +0000
Message-ID: <99957.rc598352658@nixpkgs.nixlore.dev>
In-Reply-To: <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev> <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957#discussion_r598352658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv ,fetchFromGitHub ,
> +  meson ,ninja ,vala ,pkg-config ,desktop-file-utils ,
> +  glib ,gtk3 ,libgee ,libsoup ,json-glib ,sqlite ,webkitgtk ,libmanette ,libXtst ,wrapGAppsHook
> +}:
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv, fetchFromGitHub
, meson, ninja, vala, pkg-config, desktop-file-utils
, glib, gtk3, libgee, libsoup, json-glib, sqlite, webkitgtk, libmanette, libXtst, wrapGAppsHook
}:

stdenv.mkDerivation rec {
```
