From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: 1.9.9 -> 1.9.11
Date: Sat, 06 May 2023 12:18:35 +0000
Message-ID: <230257.rc1186689191@nixpkgs.nixlore.dev>
In-Reply-To: <230257.patch.3f172367f7e5@nixpkgs.nixlore.dev>
References: <230257@nixpkgs.nixlore.dev> <230257.patch.3f172367f7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230257#discussion_r1186689191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -12,15 +12,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "segyio";
> -  version = "1.9.9";
> -
> -  patches = [
> -    # PR https://github.com/equinor/segyio/pull/531
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
