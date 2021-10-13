From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ppx_deriving_yaml: init at 0.1.0
Date: Wed, 13 Oct 2021 06:57:43 +0000
Message-ID: <139635.rc727754218@nixpkgs.nixlore.dev>
In-Reply-To: <139635.patch.566fe6994ff1@nixpkgs.nixlore.dev>
References: <139635@nixpkgs.nixlore.dev> <139635.patch.566fe6994ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139635#discussion_r727754218
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [ alcotest ];
> +
> +  meta = {
> +    description = "A YAML codec generator for OCaml";
> +    inherit (src.meta) homepage;
> +    license = lib.licenses.isc;
> +    maintainers = [ ];

```suggestion
    maintainers = [ lib.maintainers.tg-x ];
```

Would you like to add yourself as maintainer?
