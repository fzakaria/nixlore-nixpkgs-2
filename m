From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Sat, 05 Mar 2022 21:49:17 +0000
Message-ID: <162265.rc820151331@nixpkgs.nixlore.dev>
In-Reply-To: <162265.patch.a1244414d524@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev> <162265.patch.a1244414d524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#discussion_r820151331
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/smtcoq/default.nix b/pkgs/development/coq-modules/smtcoq/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ] null;
> +
> +  propagatedBuildInputs = [ trakt cvc4 ] ++ lib.optionals (!stdenv.isDarwin) [ veriT ];
> +  extraNativeBuildInputs = with coq.ocamlPackages; [ ocaml ocamlbuild ];
> +  extraBuildInputs = with coq.ocamlPackages; [ findlib num zarith ];
> +
> +  meta = {
> +    description = "Communication between Coq and SAT/SMT solvers ";

```suggestion
    description = "Communication between Coq and SAT/SMT solvers";
```
Unnecessary space.
