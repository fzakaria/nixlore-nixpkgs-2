From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: init at 0.26
Date: Mon, 18 Oct 2021 13:44:38 +0000
Message-ID: <141471.rc730937167@nixpkgs.nixlore.dev>
In-Reply-To: <141471.patch.bd11124241c1@nixpkgs.nixlore.dev>
References: <141471@nixpkgs.nixlore.dev> <141471.patch.bd11124241c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141471#discussion_r730937167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    data-encoding
> +    bisect_ppx
> +    cmdliner
> +  ];
> +
> +  checkInputs = [
> +    cacert
> +    coq.ocamlPackages.ca-certs

Why does the ocaml package not contain ca-certs?
