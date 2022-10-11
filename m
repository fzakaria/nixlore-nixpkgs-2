From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Tue, 11 Oct 2022 10:42:17 +0000
Message-ID: <194954.rc992154681@nixpkgs.nixlore.dev>
In-Reply-To: <194954.rc990629552@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.rc990629552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r992154681
X-GitHub-Login: StarGate01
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

Patch has since been upstreamed.
