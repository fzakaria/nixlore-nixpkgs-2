From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Fri, 13 Aug 2021 00:16:33 +0000
Message-ID: <127798.rc688164083@nixpkgs.nixlore.dev>
In-Reply-To: <127798.rc686621955@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev> <127798.rc686621955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#discussion_r688164083
X-GitHub-Login: Artturin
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

Sandro means this https://github.com/PhDyellow/nixpkgs/blob/d37edcd3d5d764b2ac2b9b03835adf744dc596c9/pkgs/applications/science/math/R/default.nix#L4
