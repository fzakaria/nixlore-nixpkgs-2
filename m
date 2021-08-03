From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ocamlPackages: update a bunch of libraries from the mirage universe
Date: Tue, 03 Aug 2021 14:30:36 +0000
Message-ID: <132550.rc681816426@nixpkgs.nixlore.dev>
In-Reply-To: <132550.patch.4847d1b6c284@nixpkgs.nixlore.dev>
References: <132550@nixpkgs.nixlore.dev> <132550.patch.4847d1b6c284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132550#discussion_r681816426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/ppx.nix b/pkgs/development/ocaml-modules/cstruct/ppx.nix
> @@ -13,20 +13,8 @@ buildDunePackage {
>  
>    minimumOCamlVersion = "4.07";
>  
> -  # prevent ANSI escape sequences from messing up the test cases
> -  # https://github.com/mirage/ocaml-cstruct/issues/283
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
