From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Wed, 11 Aug 2021 08:38:03 +0000
Message-ID: <127798.rc686621955@nixpkgs.nixlore.dev>
In-Reply-To: <127798.patch.a21caa7f193f@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev> <127798.patch.a21caa7f193f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#discussion_r686621955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -30,19 +30,6 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./no-usr-local-search-paths.patch
> -  ] ++ lib.optionals (!withRecommendedPackages) [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
