From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 21:17:07 +0000
Message-ID: <189045.rc960033664@nixpkgs.nixlore.dev>
In-Reply-To: <189045.rc960015474@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.rc960015474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r960033664
X-GitHub-Login: leungbk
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

`git blame` in the opam file you linked shows that upstream changed the license in that file from GPL2 to ISC, so that is what we'll go with.
