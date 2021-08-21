From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 16:24:37 +0000
Message-ID: <135087.rc693373832@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.679c67ced8e8@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.679c67ced8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693373832
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/3.6.nix b/pkgs/development/libraries/zeroc-ice/3.6.nix
> @@ -27,13 +27,6 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
> -    # Fixes compilation issues with GCC 8 using one of the patches
> -    # provided in https://github.com/zeroc-ice/ice/issues/82
> -    ( fetchpatch {
> -      url = "https://github.com/zeroc-ice/ice/commit/a6a4981616b669432ff7b588179d6e93694d9e3f.patch";
> -      sha256 = "17j5r7gsa3izrm7zln4mrp7l16h532gvmpas0kzglybicbiz7d56";
> -      stripLen = 1;
> -    })

This patch was [applied to 3.7.6](https://github.com/zeroc-ice/ice/commit/a6a4981616b669432ff7b588179d6e93694d9e3f).
