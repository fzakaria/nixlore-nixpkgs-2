From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.dtools, ocamlPackages.duppy, ocamlPackages.lo, ocamlPackages.magic: init
Date: Sat, 04 Jun 2022 21:31:20 +0000
Message-ID: <176149.rc889617688@nixpkgs.nixlore.dev>
In-Reply-To: <176149.patch.22dc4bf46da4@nixpkgs.nixlore.dev>
References: <176149@nixpkgs.nixlore.dev> <176149.patch.22dc4bf46da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176149#discussion_r889617688
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lo/default.nix b/pkgs/development/ocaml-modules/lo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ liblo ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/savonet/ocaml-lo";
> +    description = "Library providing various helper functions to make daemons";

```suggestion
    description = "Bindings for LO library";
```
