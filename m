From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Sat, 31 Dec 2022 13:11:20 +0000
Message-ID: <207359.rc1059642337@nixpkgs.nixlore.dev>
In-Reply-To: <207359.patch.45b015a1650f@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.patch.45b015a1650f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1059642337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/bim/default.nix b/pkgs/development/octave-modules/bim/default.nix
> @@ -9,9 +9,11 @@ buildOctavePackage rec {
>    pname = "bim";
>    version = "1.1.6";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-pv64swrPlgopBlubpAlfoD9KJlOSgF9wdbgdHHTcr9c=";
> +  src = fetchFromGitHub {

How does this commit - changing some of the srcs' hosting website, affects the update script? Does the update script handle these hosting websites just as well?
