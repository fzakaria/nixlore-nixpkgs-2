From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets-kicad-macos init at 3.0.4
Date: Sun, 27 Dec 2020 01:33:40 +0000
Message-ID: <98538.rc549051056@nixpkgs.nixlore.dev>
In-Reply-To: <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
References: <98538@nixpkgs.nixlore.dev> <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98538#discussion_r549051056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/kicad.nix b/pkgs/development/libraries/wxwidgets/3.0/kicad.nix
> @@ -0,0 +1,76 @@
> [...]
> +# will use a stock wxwidgets on macOS, obviating the need for this packages.
> +
> +{ stdenv, fetchgit, fetchurl, pkgconfig
> +, libXinerama, libSM, libXxf86vm, gtk3, xorgproto, gst_all_1
> +, libGLU, libGL
> +, compat24 ? false, compat26 ? true
> +, setfile, AGL, Carbon, Cocoa, Kernel, QTKit, WebKit, AVFoundation, AVKit
> +, ...

```suggestion
```
