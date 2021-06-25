From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Fri, 25 Jun 2021 14:59:07 +0000
Message-ID: <126721.rc658831490@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658516812@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658516812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658831490
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +  propagatedBuildInputs = [
> +    bz2
> +    camlzip
> +    ocaml_extlib
> +    ocamlgraph
> +    stdlib-shims
> +  ];

For instance, `parmap` must NOT be propagated, as it is only used for building the `dose-challenged` binary.
