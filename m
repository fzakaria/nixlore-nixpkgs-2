From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.js_of_ocaml*: 3.7.0 -> 3.8.0
Date: Fri, 18 Dec 2020 23:30:26 +0000
Message-ID: <106343.rc546145273@nixpkgs.nixlore.dev>
In-Reply-To: <106343.rc546109395@nixpkgs.nixlore.dev>
References: <106343@nixpkgs.nixlore.dev> <106343.rc546109395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106343#discussion_r546145273
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/camlp4.nix b/pkgs/development/tools/ocaml/js_of_ocaml/camlp4.nix
> @@ -1,21 +1,19 @@
> [...]
>  
> -	inherit (js_of_ocaml-compiler) installPhase meta;
> +  inherit (js_of_ocaml-compiler) meta useDune2;
>  
> -	buildInputs = [ ocaml findlib dune camlp4 ocsigen_deriving ];
> -
> -	buildPhase = "dune build -p js_of_ocaml-camlp4";
> +  buildInputs = [ ocaml findlib dune camlp4 ocsigen_deriving ];

No, I don't think so, missed them when cleaning up probably.
