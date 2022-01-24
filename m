From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlbuild: rename name to pname&version
Date: Mon, 24 Jan 2022 13:10:24 +0000
Message-ID: <156500.rc790726401@nixpkgs.nixlore.dev>
In-Reply-To: <156500.patch.4861b5971b9b@nixpkgs.nixlore.dev>
References: <156500@nixpkgs.nixlore.dev> <156500.patch.4861b5971b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156500#discussion_r790726401
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, ocaml, findlib }:
>  stdenv.mkDerivation rec {
> -  name = "ocamlbuild-${version}";
> +  pname = "ocamlbuild";

```suggestion
  pname = "ocaml${ocaml.version}-ocamlbuild";
```
