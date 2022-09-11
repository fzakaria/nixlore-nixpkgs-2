From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: init at 0.15.0
Date: Sun, 11 Sep 2022 20:05:34 +0000
Message-ID: <190834.rc967881705@nixpkgs.nixlore.dev>
In-Reply-To: <190834.patch.207e7e254e25@nixpkgs.nixlore.dev>
References: <190834@nixpkgs.nixlore.dev> <190834.patch.207e7e254e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190834#discussion_r967881705
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/ludusavi/default.nix b/pkgs/applications/backup/ludusavi/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, rustPlatform, fetchCrate, cmake, pkg-config, freetype, expat,libX11 ,xorg,fontconfig}:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib
, rustPlatform
, fetchCrate
, cmake
, expat
, fontconfig
, freetype
, libX11
, libXcursor
, libXi
, libXrandr
, libxcb
, pkg-config
}:

rustPlatform.buildRustPackage rec {
```
