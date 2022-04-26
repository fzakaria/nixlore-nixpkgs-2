From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocaml-lsp update
Date: Tue, 26 Apr 2022 18:28:19 +0000
Message-ID: <170142.rc859025519@nixpkgs.nixlore.dev>
In-Reply-To: <170142.patch.c0b6df2b8641@nixpkgs.nixlore.dev>
References: <170142@nixpkgs.nixlore.dev> <170142.patch.c0b6df2b8641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170142#discussion_r859025519
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -10,10 +10,14 @@
> [...]
>  let params =
> -  if lib.versionAtLeast ocaml.version "4.13"
> +  if lib.versionAtLeast ocaml.version "4.14"
>    then {
> -    version = "1.10.3";
> -    sha256 = "sha256-o6wQc7Byi5T0vbARF3LAq69/9wMkOZRQ6rcVa/rBUfE=";
> +    version = "1.11.1";
> +    sha256 = "sha256-jqiqGB6wXSXtWyqOAS/zZNPa0ezHthQdeLtYI0gc1qQ=";

```suggestion
    sha256 = "sha256-KlMFh05O04I0Xil2B+nL2hUxZw0jaDMUnI23oUwGyhs=";
```
