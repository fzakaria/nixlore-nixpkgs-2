From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: 2.5.2 -> 2.7.1
Date: Wed, 07 Apr 2021 14:02:09 +0000
Message-ID: <118730.rc608683900@nixpkgs.nixlore.dev>
In-Reply-To: <118730.patch.962cac656b11@nixpkgs.nixlore.dev>
References: <118730@nixpkgs.nixlore.dev> <118730.patch.962cac656b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118730#discussion_r608683900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flint/default.nix b/pkgs/development/libraries/flint/default.nix
> @@ -41,14 +41,6 @@ stdenv.mkDerivation rec {
>    # issues with ntl -- https://github.com/wbhart/flint2/issues/487
>    NIX_CXXSTDLIB_COMPILE = "-std=c++11";
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
