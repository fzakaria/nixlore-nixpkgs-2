From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Fri, 08 Oct 2021 12:56:03 +0000
Message-ID: <134424.rc724985747@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.4282e2f5394f@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.4282e2f5394f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r724985747
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/json-data-encoding/default.nix b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
> @@ -1,14 +1,14 @@
> -{ lib, fetchFromGitLab, buildDunePackage, uri, crowbar }:
> +{ lib, fetchFromGitLab, buildDunePackage, uri, crowbar, alcotest }:
>  
>  buildDunePackage rec {
>    pname = "json-data-encoding";
> -  version = "0.8";
> +  version = "0.10";

```suggestion
  minimalOCamlVersion = "4.10";
```
Build fails with OCaml < 4.10.
