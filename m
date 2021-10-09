From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Sat, 09 Oct 2021 18:59:35 +0000
Message-ID: <134424.rc725524046@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.e19688a5a068@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.e19688a5a068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r725524046
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "15xk6bgdzsf04d6wdjpr3s1ci2g7d7qnbq3102avkz179d5n62h7";
> +  };
> +
> +  buildInputs = [
> +    ocaml
> +    findlib
> +    utop
> +  ];

The `ncurses` library is needed as a build input with OCaml < 4.07.
