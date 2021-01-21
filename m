From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hxd: init at 0.2.0
Date: Thu, 21 Jan 2021 21:50:34 +0000
Message-ID: <109758.rc562220373@nixpkgs.nixlore.dev>
In-Reply-To: <109758.rc562196756@nixpkgs.nixlore.dev>
References: <109758@nixpkgs.nixlore.dev> <109758.rc562196756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109758#discussion_r562220373
X-GitHub-Login: sternenseemann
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

Seems like it!
