From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero 0.17.1.3 -> 0.17.1.5
Date: Sat, 05 Dec 2020 22:27:44 +0000
Message-ID: <106010.rc536904681@nixpkgs.nixlore.dev>
In-Reply-To: <106010.patch.7e3fc72080bc@nixpkgs.nixlore.dev>
References: <106010@nixpkgs.nixlore.dev> <106010.patch.7e3fc72080bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106010#discussion_r536904681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
> @@ -59,14 +59,7 @@ stdenv.mkDerivation rec {
>      chmod -R +w source/monero
>    '';
>  
> -  patches = [
> -    ./move-log-file.patch
> -    # fix build failure due to invalid use of CMAKE_PREFIX_PATH
> -    (fetchpatch {

Please remove fetchpatch from inputs
