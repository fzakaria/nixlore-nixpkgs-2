From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 11:16:25 +0000
Message-ID: <212328.rc1085141310@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085132502@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085132502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085141310
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,177 @@
> +## RFC: should we use "hostPackages" to get the packages we need for "nativeBuildInputs"?
> +{ lib, stdenv, stdenvNoCC, hostPlatform, callPackage, fetchFromGitHub, fetchurl, writeText,
> +  ninja, gnumake, patchelf, python3, clang-tools, pkg-config, openssh, git, gclient-wrapped }:

move all parameters to default.nix, so we can override them in pkgs/top-level/all-packages.nix
