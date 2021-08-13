From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Fri, 13 Aug 2021 00:18:33 +0000
Message-ID: <127798.rc688164699@nixpkgs.nixlore.dev>
In-Reply-To: <127798.rc686621955@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev> <127798.rc686621955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#discussion_r688164699
X-GitHub-Login: PhDyellow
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

Ah, thanks @Artturin!
