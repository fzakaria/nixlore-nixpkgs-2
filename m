From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.phylogenetics: unstable-2020-11-23 -> 0.0.0
Date: Fri, 12 Nov 2021 13:04:26 +0000
Message-ID: <145553.rc748270905@nixpkgs.nixlore.dev>
In-Reply-To: <145553.patch.3507b39d9226@nixpkgs.nixlore.dev>
References: <145553@nixpkgs.nixlore.dev> <145553.patch.3507b39d9226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145553#discussion_r748270905
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/phylogenetics/default.nix b/pkgs/development/ocaml-modules/phylogenetics/default.nix
> @@ -1,30 +1,38 @@
> [...]
> -  minimumOCamlVersion = "4.08";  # e.g., uses Float.min
> +  minimumOCamlVersion = "4.08";
>  
> -  checkInputs = [ alcotest ];
> -  buildInputs = [ menhir ];
> -  propagatedBuildInputs = [ angstrom-unix biocaml gnuplot gsl lacaml owl ppx_deriving printbox ];
> +  checkInputs = [ alcotest bppsuite ];
> +  buildInputs = [ menhir menhirLib ];

menhirLib should be propagated.
