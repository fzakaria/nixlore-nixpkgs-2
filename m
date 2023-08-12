From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numba: unstable-2023-08-02 -> unstable-2023-08-11
Date: Sat, 12 Aug 2023 13:07:47 +0000
Message-ID: <248370.rc1292287385@nixpkgs.nixlore.dev>
In-Reply-To: <248370.rc1292167153@nixpkgs.nixlore.dev>
References: <248370@nixpkgs.nixlore.dev> <248370.rc1292167153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248370#discussion_r1292287385
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -27,17 +27,16 @@
>  let
>    inherit (cudaPackages) cudatoolkit;
>  in buildPythonPackage rec {
> -  # Using an untagged version, with numpy 1.25 support, when it's released
> -  # also drop the versioneer patch in postPatch

Sorry must have gotten removed when I resolved merge conflicts. I'll update.
