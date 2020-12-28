From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: init diet, irmin-chunk, mirage-block-combinators, mirage-block-ramdisk, mirage-block-unix, wodan
Date: Mon, 28 Dec 2020 16:20:44 +0000
Message-ID: <107667.rc549404526@nixpkgs.nixlore.dev>
In-Reply-To: <107667.patch.9c7c12f9f77a@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev> <107667.patch.9c7c12f9f77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667#discussion_r549404526
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wodan/default.nix b/pkgs/development/ocaml-modules/wodan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mirage-block
> +  ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;
> +    description = "A flash-friendly, safe and flexible filesystem library";
> +    license = licenses.isc;
> +    maintainers = [ lib.maintainers.ehmry ];

`lib` is redundant here.
