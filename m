From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Mon, 12 Jul 2021 07:45:51 +0000
Message-ID: <129509.rc667700513@nixpkgs.nixlore.dev>
In-Reply-To: <129509.rc666875483@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev> <129509.rc666875483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#discussion_r667700513
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix b/pkgs/development/ocaml-modules/tezos-rust-libs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    topkg
> +    findlib
> +  ];
> +
> +  propagatedBuildInputs = [ cargo rustc ];

Correct, thank you
