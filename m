From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Fri, 16 Apr 2021 17:16:45 +0000
Message-ID: <119454.rc615006752@nixpkgs.nixlore.dev>
In-Reply-To: <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r615006752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -25,7 +25,7 @@
>  , cairo, re2, rake, gobject-introspection, gdk-pixbuf, zeromq, czmq, graphicsmagick, libcxx
>  , file, libvirt, glib, vips, taglib, libopus, linux-pam, libidn, protobuf, fribidi, harfbuzz
>  , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook, atk
> -, bundler, libsass, libselinux ? null, libsepol ? null, shared-mime-info
> +, bundler, libsass, libselinux, libsepol, shared-mime-info, libthai, libdatrie

```suggestion
, bundler, libsass, libselinux, libsepol, shared-mime-info, libthai, libdatrie, DarwinTools
```
Please do not use darwin directly as an input.
