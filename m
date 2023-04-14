From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.morbig: init at 0.11.0
Date: Fri, 14 Apr 2023 09:36:28 +0000
Message-ID: <226101.rc1166595187@nixpkgs.nixlore.dev>
In-Reply-To: <226101.patch.695337622b84@nixpkgs.nixlore.dev>
References: <226101@nixpkgs.nixlore.dev> <226101.patch.695337622b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226101#discussion_r1166595187
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/morbig/default.nix b/pkgs/development/ocaml-modules/morbig/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with ocamlPackages; [
> +    menhirLib
> +    ppx_deriving_yojson
> +    visitors
> +    yojson
> +  ];

These packages should be taken individually as arguments instead of the `ocamlPackagse` set.
