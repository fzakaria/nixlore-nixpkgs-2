From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 16:56:47 +0000
Message-ID: <108022.rc550556641@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550556641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -19,7 +19,7 @@
>  
>  { lib, fetchurl, writeScript, ruby, kerberos, libxml2, libxslt, python, stdenv, which
>  , libiconv, postgresql, v8, clang, sqlite, zlib, imagemagick
> -, pkgconfig , ncurses, xapian, gpgme, util-linux, tzdata, icu, libffi

I don't want to nitpick to much but I think it would be a good idea to move the pkg-config changes to a separate PR for the packages which did not change cmake to nativeBuildInputs. Also moving pkg-config alone should also be a separate PR to keep this one as small as possible.
