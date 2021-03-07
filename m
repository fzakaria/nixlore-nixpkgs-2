From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hercules CI updates
Date: Sun, 07 Mar 2021 18:21:38 +0000
Message-ID: <115330.rc589068194@nixpkgs.nixlore.dev>
In-Reply-To: <115330.rc589064838@nixpkgs.nixlore.dev>
References: <115330@nixpkgs.nixlore.dev> <115330.rc589064838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115330#discussion_r589068194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix b/pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
> @@ -0,0 +1,21 @@
> +{ mkDerivation, ansi-wl-pprint, base, fetchgit, lib, process, QuickCheck
> +, transformers, transformers-compat
> +}:
> +mkDerivation {
> +  pname = "hercules-ci-optparse-applicative";
> +  version = "0.16.1.0";
> +  src = fetchgit {

That does look nicer, but it's generated code. I'd rather avoid the unnecessary diff lines next time I generate it. (Though hopefully I can remove it by then)
