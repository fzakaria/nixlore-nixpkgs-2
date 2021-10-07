From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Thu, 07 Oct 2021 16:11:34 +0000
Message-ID: <134424.rc724331486@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r724331486
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/getopt/default.nix b/pkgs/development/ocaml-modules/getopt/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchzip, stdenv, ocaml, findlib, ocamlbuild }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "getopt";

```suggestion
  pname = "ocaml${ocaml.version}-getopt";
```
