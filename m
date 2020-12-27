From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets-kicad-macos init at 3.0.4
Date: Sun, 27 Dec 2020 01:34:14 +0000
Message-ID: <98538.rc549051087@nixpkgs.nixlore.dev>
In-Reply-To: <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
References: <98538@nixpkgs.nixlore.dev> <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98538#discussion_r549051087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/kicad.nix b/pkgs/development/libraries/wxwidgets/3.0/kicad.nix
> @@ -0,0 +1,76 @@
> +# kicad requires a special, patched version of wxwidgets on macOS. This is the
> +# purpose of this package. Hopefully, this will eventually go away and KiCad
> +# will use a stock wxwidgets on macOS, obviating the need for this packages.
> +
> +{ stdenv, fetchgit, fetchurl, pkgconfig

```suggestion
{ stdenv, fetchgit, fetchurl, pkg-config
```
