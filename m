From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocaml-lsp update
Date: Tue, 26 Apr 2022 18:55:00 +0000
Message-ID: <170142.rc859046447@nixpkgs.nixlore.dev>
In-Reply-To: <170142.patch.c0b6df2b8641@nixpkgs.nixlore.dev>
References: <170142@nixpkgs.nixlore.dev> <170142.patch.c0b6df2b8641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170142#discussion_r859046447
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -10,10 +10,14 @@
> [...]
> +    sha256 = "sha256-jqiqGB6wXSXtWyqOAS/zZNPa0ezHthQdeLtYI0gc1qQ=";
> +  } else if lib.versionAtLeast ocaml.version "4.13"
> +  then {
> +    version = "1.10.5";
> +    sha256 = "sha256-TeJS6t1ruWhWPvWNatrnSUWI6T17XKiosHLYizBDDcw=";
>    } else if lib.versionAtLeast ocaml.version "4.12"
>    then {
>      version = "1.9.0";

```suggestion
    version = "1.9.1";
    sha256 = "sha256-zxzbJX1O8e0aBelRJksRx9x9MGa/RIERyxfGe+Vt3O4=";
```
https://github.com/ocaml/ocaml-lsp/tree/1.9.1
