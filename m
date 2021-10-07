From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Thu, 07 Oct 2021 16:10:51 +0000
Message-ID: <134424.rc724330924@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.9abfe91bd66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r724330924
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/getopt/default.nix b/pkgs/development/ocaml-modules/getopt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = true;
> +  createFindlibDestdir = true;
> +
> +  meta = {
> +    inherit (ocaml.meta) platforms;
> +    homepage = "https://github.com/gildor478/ocaml-getopt";
> +    description = "Parsing of command line arguments (similar to GNU GetOpt) for OCaml";
> +    licence = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
