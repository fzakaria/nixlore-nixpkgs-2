From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Sat, 08 Oct 2022 11:23:40 +0000
Message-ID: <194954.rc990629552@nixpkgs.nixlore.dev>
In-Reply-To: <194954.patch.ff5c758289b2@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.patch.ff5c758289b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r990629552
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    })
> +  ];
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-BiLwE42T8AdjpQG6htOlnDIp2Gu0ewbyo9iX/KH4weQ=";
> +    patches = [

Can you not factor out the `patches` here instead of repeating yourself?
