From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] override ap-normalize version with 0.1.0.1
Date: Thu, 22 Jul 2021 09:14:16 +0000
Message-ID: <130946.rc674629462@nixpkgs.nixlore.dev>
In-Reply-To: <130946.rc674439394@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev> <130946.rc674439394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946#discussion_r674629462
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
> @@ -0,0 +1,17 @@
> +{ mkDerivation, base, fetchgit, inspection-testing, lib
> +, transformers
> +}:
> +mkDerivation {
> +  pname = "ap-normalize";
> +  version = "0.1.0.1";
> +  src = fetchgit {

As said [above](https://github.com/NixOS/nixpkgs/pull/130946#discussion_r674075476), regenerating the file using `cabal2nix` will cause it to fetch the sdist tarball from hackage, which is preferrable in every way.
