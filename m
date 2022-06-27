From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mldoc: init at 1.3.9
Date: Mon, 27 Jun 2022 04:28:54 +0000
Message-ID: <178870.rc906962782@nixpkgs.nixlore.dev>
In-Reply-To: <178870.rc906116379@nixpkgs.nixlore.dev>
References: <178870@nixpkgs.nixlore.dev> <178870.rc906116379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178870#discussion_r906962782
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mldoc/default.nix b/pkgs/development/ocaml-modules/mldoc/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    js_of_ocaml
> +    js_of_ocaml-ppx
> +    ppx_deriving_yojson
> +    uri'
> +    yojson
> +    lwt
> +    xmlm
> +  ];

No problem. I think that `ppx_deriving` is needed:

> $ ocamlfind query -r mldoc
ocamlfind: Package \`ppx_deriving.runtime' not found - required by `mldoc'
