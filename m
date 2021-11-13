From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Sat, 13 Nov 2021 20:09:30 +0000
Message-ID: <145697.rc748761044@nixpkgs.nixlore.dev>
In-Reply-To: <145697.patch.df6bfa5e3a06@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev> <145697.patch.df6bfa5e3a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#discussion_r748761044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix b/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
> @@ -20,14 +20,6 @@ stdenv.mkDerivation rec {
>  
>    NIX_CFLAGS_COMPILE="-Wno-error=incompatible-pointer-types";
>  
> -  # Fix build for 5.12 kernels
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
