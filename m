From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hxd: init at 0.2.0
Date: Thu, 21 Jan 2021 21:06:07 +0000
Message-ID: <109758.rc562196756@nixpkgs.nixlore.dev>
In-Reply-To: <109758.patch.d6d08776965f@nixpkgs.nixlore.dev>
References: <109758@nixpkgs.nixlore.dev> <109758.patch.d6d08776965f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109758#discussion_r562196756
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    angstrom
> +    stdlib-shims
> +    rresult
> +    fmt
> +    fpath
> +  ];

Many of these libraries need not be propagated. `stdlib-shims` only seems enough.
