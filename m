From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.pfff: init at 2021-12-14
Date: Mon, 23 Jan 2023 23:36:18 +0000
Message-ID: <151722.rc1084679789@nixpkgs.nixlore.dev>
In-Reply-To: <151722.patch.a2e8bd1d56bc@nixpkgs.nixlore.dev>
References: <151722@nixpkgs.nixlore.dev> <151722.patch.a2e8bd1d56bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151722#discussion_r1084679789
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pfff/default.nix b/pkgs/development/ocaml-modules/pfff/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    ocaml
> +    opam
> +    perl
> +    dune_2
> +    menhir
> +    grain_dypgen
> +  ];
> +

```suggestion
  nativeBuildInputs = [
    opam
    perl
    menhir
    grain_dypgen
  ];
```

Already added by `buildDunePackage`
