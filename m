From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Fri, 09 Jul 2021 11:19:31 +0000
Message-ID: <129509.rc666875347@nixpkgs.nixlore.dev>
In-Reply-To: <129509.patch.d5e56072aa9d@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev> <129509.patch.d5e56072aa9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#discussion_r666875347
X-GitHub-Login: vbgl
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

Don’t you need `ocaml` there? Why did you add `topkg` and `findlib`?
