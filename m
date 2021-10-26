From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapely: 1.7.1 -> 1.8.0
Date: Tue, 26 Oct 2021 21:44:29 +0000
Message-ID: <142907.rc736945014@nixpkgs.nixlore.dev>
In-Reply-To: <142907.patch.9e21b3238eb2@nixpkgs.nixlore.dev>
References: <142907@nixpkgs.nixlore.dev> <142907.patch.9e21b3238eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142907#discussion_r736945014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -38,16 +38,6 @@ buildPythonPackage rec {
>    GEOS_LIBRARY_PATH = "${geos}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}";
>  
>    patches = [
> -    # Fix with geos 3.9. This patch will be part of the next release after 1.7.1
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
