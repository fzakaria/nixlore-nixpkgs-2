From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.json-data-encdoing: init at 0.8, ocamlPackages.data-encdoing: init at 0.2.0
Date: Fri, 09 Jul 2021 06:56:10 +0000
Message-ID: <129444.rc666716188@nixpkgs.nixlore.dev>
In-Reply-To: <129444.rc666703135@nixpkgs.nixlore.dev>
References: <129444@nixpkgs.nixlore.dev> <129444.rc666703135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129444#discussion_r666716188
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/json-data-encoding/default.nix b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://gitlab.com/nomadic-labs/json-data-encoding";
> +    description = "Type-safe encoding to and decoding from JSON";
> +    license = lib.licenses.lgpl3;

0.8 is released under this license: https://opam.ocaml.org/packages/json-data-encoding/json-data-encoding.0.8/
later versions are MIT
