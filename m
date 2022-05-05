From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 22:02:07 +0000
Message-ID: <171656.rc866346987@nixpkgs.nixlore.dev>
In-Reply-To: <171656.patch.4b227488a13f@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.patch.4b227488a13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866346987
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -64,7 +81,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> +    "-Wno-dev"
>      "-DVC_INTRINSICS_SRC=${vc_intrinsics_src}"
> +    "-DIGC_OPTION__SPIRV_TOOLS_MODE=Prebuilds"
>      "-DINSTALL_SPIRVDLL=0"

CMake Warning:
  Manually-specified variables were not used by the project:
    ...
    INSTALL_SPIRVDLL
