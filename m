From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocaml-lsp update
Date: Tue, 26 Apr 2022 20:02:45 +0000
Message-ID: <170142.rc859098991@nixpkgs.nixlore.dev>
In-Reply-To: <170142.rc859010447@nixpkgs.nixlore.dev>
References: <170142@nixpkgs.nixlore.dev> <170142.rc859010447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170142#discussion_r859098991
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -324,8 +324,14 @@ let
> [...]
>  
> +    dune-rpc = callPackage ../development/ocaml-modules/dune-rpc { };
> +
>      dune-site = callPackage ../development/ocaml-modules/dune-site { };
>  
> +    fiber = callPackage ../development/ocaml-modules/fiber { };
> +
> +    xdg = callPackage ../development/ocaml-modules/xdg { };

I reordered the list alphabetically.
