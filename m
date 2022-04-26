From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocaml-lsp update
Date: Tue, 26 Apr 2022 18:45:28 +0000
Message-ID: <170142.rc859038494@nixpkgs.nixlore.dev>
In-Reply-To: <170142.patch.c0b6df2b8641@nixpkgs.nixlore.dev>
References: <170142@nixpkgs.nixlore.dev> <170142.patch.c0b6df2b8641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170142#discussion_r859038494
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -10,10 +10,14 @@
> [...]
>    then {
> -    version = "1.10.3";
> -    sha256 = "sha256-o6wQc7Byi5T0vbARF3LAq69/9wMkOZRQ6rcVa/rBUfE=";
> +    version = "1.11.1";
> +    sha256 = "sha256-jqiqGB6wXSXtWyqOAS/zZNPa0ezHthQdeLtYI0gc1qQ=";
> +  } else if lib.versionAtLeast ocaml.version "4.13"
> +  then {
> +    version = "1.10.5";

```suggestion
    version = "1.10.6";
```
1.10.6 is released
