From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 18:08:30 +0000
Message-ID: <108022.rc550611665@nixpkgs.nixlore.dev>
In-Reply-To: <108022.rc550556641@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.rc550556641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550611665
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -19,7 +19,7 @@
>  
>  { lib, fetchurl, writeScript, ruby, kerberos, libxml2, libxslt, python, stdenv, which
>  , libiconv, postgresql, v8, clang, sqlite, zlib, imagemagick
> -, pkgconfig , ncurses, xapian, gpgme, util-linux, tzdata, icu, libffi

Right, I'll stop performing `pkgconfig` -> `pkg-config` changes for the remainder of this PR and do it in a different one.
