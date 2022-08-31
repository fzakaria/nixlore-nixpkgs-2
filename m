From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 21:04:11 +0000
Message-ID: <189045.rc960024682@nixpkgs.nixlore.dev>
In-Reply-To: <189045.rc960015474@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.rc960015474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r960024682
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

I was looking at https://github.com/jnavila/plotkicadsch/blob/e5f94e479a620f9b86df82c023a1b9dec8e6a695/COPYING#L1-L29 when I wrote that. I really don't know which to choose or if we should simply use both.
