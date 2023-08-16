From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Wed, 16 Aug 2023 17:34:58 +0000
Message-ID: <247022.rc1296233992@nixpkgs.nixlore.dev>
In-Reply-To: <247022.rc1295427869@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev> <247022.rc1295427869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#discussion_r1296233992
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -747,6 +752,40 @@ let
> [...]
> +          piqi-ocaml = self.piqi-ocaml.override { inherit piqi; };
> +        };
> +
> +      ppx_bap = callPackage ../development/ocaml-modules/ppx_bap { };
> +
> +      torch = callPackage ../development/ocaml-modules/torch {
> +        inherit (pkgs.python3Packages) torch;
> +      };

Ack, reverted changes to torch.
