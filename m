From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 16:20:26 +0000
Message-ID: <127522.rc654957808@nixpkgs.nixlore.dev>
In-Reply-To: <127522.patch.a1d1b7e2849b@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.patch.a1d1b7e2849b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654957808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, boost, pkg-config, lcms2, tinyxml, git }:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
