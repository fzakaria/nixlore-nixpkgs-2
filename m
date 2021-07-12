From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Mon, 12 Jul 2021 07:45:38 +0000
Message-ID: <129509.rc667700389@nixpkgs.nixlore.dev>
In-Reply-To: <129509.rc666876443@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev> <129509.rc666876443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#discussion_r667700389
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix b/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = {
> +    homepage = "https://gitlab.com/tezos/tezos-rust-libs";
> +    description = "Tezos: all rust dependencies and their dependencies";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.ulrikstrid ];
> +  };
> +
> +  createFindlibDestdir = true;

It seems like this line is not needed, but the install fails if I don't have findlib as a dependency
