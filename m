From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Mon, 12 Jul 2021 07:46:50 +0000
Message-ID: <129509.rc667701109@nixpkgs.nixlore.dev>
In-Reply-To: <129509.rc666875347@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev> <129509.rc666875347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#discussion_r667701109
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix b/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1ffkzbvb0ls4wk9205g3xh2c26cmwnl68x43gh6dm9z4xsic94v5";
> +  };
> +
> +  buildInputs = [
> +    topkg
> +    findlib
> +  ];

the install fails if I don't have `findlib` as a dependency, I guess it's because I'm using `$OCAMLFIND_DESTDIR` in the `installPhase`
