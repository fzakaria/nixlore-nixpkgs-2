From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudf: init 0.9
Date: Thu, 10 Jun 2021 21:05:29 +0000
Message-ID: <126483.rc649531913@nixpkgs.nixlore.dev>
In-Reply-To: <126483.rc649481275@nixpkgs.nixlore.dev>
References: <126483@nixpkgs.nixlore.dev> <126483.rc649481275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126483#discussion_r649531913
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "all"
> +    "opt"
> +  ];
> +  buildInputs = [
> +    findlib
> +    glib
> +    ocaml
> +    ocaml_extlib

You can read the META file (it has a “requires” field); or you can use findlib to query your package (e.g., `ocamlfind query -r cudf`).
