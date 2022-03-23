From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Wed, 23 Mar 2022 01:31:29 +0000
Message-ID: <165161.rc832760677@nixpkgs.nixlore.dev>
In-Reply-To: <165161.patch.b3529accfb22@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev> <165161.patch.b3529accfb22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#discussion_r832760677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -7,11 +7,11 @@
> [...]
>  , libjpeg, zlib, dbus, dbus-glib, bzip2, xorg
>  , freetype, fontconfig, file, nspr, nss
> -, yasm, libGLU, libGL, sqlite, unzip, makeWrapper
> +, libGLU, libGL, sqlite, unzip, makeWrapper
>  , hunspell, libevent, libstartup_notification
>  , libvpx
> -, icu70, libpng, glib, pciutils
> -, autoconf213, which, gnused, rustPackages, rustPlatform

Can we carry this commit easily over to spidermonkey and palemoon? If so we could drop autoconf213.
