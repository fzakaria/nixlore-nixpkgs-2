From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:13:39 +0000
Message-ID: <126894.rc651376905@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651376905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlscript/default.nix b/pkgs/development/tools/ocaml/ocamlscript/default.nix
> @@ -1,8 +1,9 @@
>  {lib, stdenv, fetchurl, ocaml, findlib, camlp4}:
>  stdenv.mkDerivation {
> -  name = "ocamlscript-2.0.3";
> +  pname = "ocamlscript";
> +  version = "2.0.3";
>    src = fetchurl {
> -    url = "http://mjambon.com/releases/ocamlscript/ocamlscript-2.0.3.tar.gz";
> +    url = "http://mjambon.com/releases/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://mjambon.com/releases/${pname}/${pname}-${version}.tar.gz";
```
