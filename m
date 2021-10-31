From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: rename `name` to `pname`
Date: Sun, 31 Oct 2021 19:20:04 +0000
Message-ID: <143994.rc739864899@nixpkgs.nixlore.dev>
In-Reply-To: <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
References: <143994@nixpkgs.nixlore.dev> <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143994#discussion_r739864899
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/default.nix b/pkgs/build-support/ocaml/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, writeText, ocaml, findlib, ocamlbuild, camlp4 }:
>  
> -{ name, version, nativeBuildInputs ? [],
> +{ pname, version, nativeBuildInputs ? [],

```suggestion
{ pname ? args.name, version, nativeBuildInputs ? [],
```
