From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 20:51:25 +0000
Message-ID: <189045.rc960015474@nixpkgs.nixlore.dev>
In-Reply-To: <189045.patch.9a64a6d1ef03@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.patch.9a64a6d1ef03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r960015474
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/plotkicadsch/default.nix b/pkgs/development/ocaml-modules/plotkicadsch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha
> +    tyxml
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jnavila/plotkicadsch";
> +    description = "A small tool to export Kicad Sch files to SVG pictures";
> +    license = licenses.gpl2Only;

```suggestion
    license = licenses.isc;
```

https://github.com/jnavila/plotkicadsch/blob/master/LICENSE.md

Can you confirm the license?
