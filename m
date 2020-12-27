From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Sun, 27 Dec 2020 01:32:39 +0000
Message-ID: <97101.rc549050980@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.27830c70b1e2@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.27830c70b1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r549050980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/mac.nix b/pkgs/development/libraries/wxwidgets/3.0/mac.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchzip, expat, libiconv, libjpeg, libpng, libtiff, zlib
>  # darwin only attributes
>  , derez, rez, setfile
> -, AGL, Cocoa, Kernel
> +, AGL, Cocoa, WebKit, Kernel

```suggestion
, AGL, Cocoa, Kernel, WebKit
```
