From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.ocaml-lsp: 1.14.1 -> 1.14.2
Date: Wed, 09 Nov 2022 20:14:01 +0000
Message-ID: <200164.rc1018372238@nixpkgs.nixlore.dev>
In-Reply-To: <200164.patch.68dd3b7de2b9@nixpkgs.nixlore.dev>
References: <200164@nixpkgs.nixlore.dev> <200164.patch.68dd3b7de2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200164#discussion_r1018372238
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlc-loc/default.nix b/pkgs/development/ocaml-modules/ocamlc-loc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  dontAddPrefix = true;
> +
> +  preBuild = ''
> +    rm -rf vendor/csexp
> +    rm -rf vendor/pp
> +  '';
> +
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
