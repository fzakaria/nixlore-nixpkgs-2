From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Mon, 28 Feb 2022 13:41:11 +0000
Message-ID: <143320.rc815897788@nixpkgs.nixlore.dev>
In-Reply-To: <143320.patch.f30d5afabab7@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.patch.f30d5afabab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r815897788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30444,6 +30444,8 @@ with pkgs;
>  
>    tessera = callPackage ../applications/blockchains/tessera { };
>  
> +  tezos-node = callPackage ../applications/blockchains/tezos/node.nix { ocamlPackages =  ocaml-ng.ocamlPackages_4_12; };

```suggestion
  tezos-node = callPackage ../applications/blockchains/tezos/node.nix { ocamlPackages = ocaml-ng.ocamlPackages_4_12; };
```
