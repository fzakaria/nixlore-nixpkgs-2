From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Mon, 08 Nov 2021 18:37:03 +0000
Message-ID: <144798.rc744993742@nixpkgs.nixlore.dev>
In-Reply-To: <144798.patch.5641c103cd11@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.patch.5641c103cd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r744993742
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/recastnavigation/default.nix b/pkgs/development/libraries/recastnavigation/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, libGL, SDL2, libGLU }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "recastai";
> +  # use latest revision for the CMake build process and OpenMW
> +  # OpenMW use e75adf86f91eb3082220085e42dda62679f9a3ea
> +  version = "2021-03-05";

```suggestion
  version = "unstable-2021-03-05";
```
