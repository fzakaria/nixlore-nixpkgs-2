From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackage.odoc: 1.5.3 -> 2.1.1
Date: Tue, 19 Jul 2022 04:23:07 +0000
Message-ID: <181884.rc924045849@nixpkgs.nixlore.dev>
In-Reply-To: <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
References: <181884@nixpkgs.nixlore.dev> <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181884#discussion_r924045849
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
> @@ -1,25 +1,32 @@
>  { lib, fetchurl, buildDunePackage, ocaml
>  , astring, cmdliner, cppo, fpath, result, tyxml
> -, markup, alcotest, yojson, sexplib, jq
> +, markup, alcotest, yojson, sexplib0, jq

```suggestion
, markup, yojson, sexplib0, jq
```
