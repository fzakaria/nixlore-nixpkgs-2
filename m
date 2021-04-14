From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Wed, 14 Apr 2021 21:16:46 +0000
Message-ID: <119454.rc613592745@nixpkgs.nixlore.dev>
In-Reply-To: <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r613592745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -25,7 +25,8 @@
>  , cairo, re2, rake, gobject-introspection, gdk-pixbuf, zeromq, czmq, graphicsmagick, libcxx
>  , file, libvirt, glib, vips, taglib, libopus, linux-pam, libidn, protobuf, fribidi, harfbuzz
>  , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook, atk
> -, bundler, libsass, libselinux ? null, libsepol ? null, shared-mime-info
> +, bundler, libsass, libselinux ? null, libsepol ? null, shared-mime-info, libthai

```suggestion
, bundler, libsass, libselinux, libsepol, shared-mime-info, libthai
```
