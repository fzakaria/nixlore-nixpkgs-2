From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 18:00:52 +0000
Message-ID: <135087.rc693383537@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.679c67ced8e8@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.679c67ced8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693383537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/3.6.nix b/pkgs/development/libraries/zeroc-ice/3.6.nix
> @@ -27,13 +28,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    patches = [
> -    # Fixes compilation issues with GCC 8 using one of the patches
> -    # provided in https://github.com/zeroc-ice/ice/issues/82
> -    ( fetchpatch {

Please remove the unused fetchpatch from inputs.
