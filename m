From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cstruct-async: init 6.0.0
Date: Mon, 14 Jun 2021 02:21:50 +0000
Message-ID: <126116.rc650617053@nixpkgs.nixlore.dev>
In-Reply-To: <126116.patch.058a2b0dec27@nixpkgs.nixlore.dev>
References: <126116@nixpkgs.nixlore.dev> <126116.patch.058a2b0dec27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126116#discussion_r650617053
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/async.nix b/pkgs/development/ocaml-modules/cstruct/async.nix
> @@ -0,0 +1,11 @@
> +{ lib, buildDunePackage, cstruct, async }:
> +
> +buildDunePackage rec {
> +  pname = "cstruct-async";
> +  inherit (cstruct) src version meta minimumOCamlVersion useDune2;

```suggestion
  inherit (cstruct) src version meta useDune2;
```
