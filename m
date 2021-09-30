From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump ocaml lsp 1.8.3
Date: Thu, 30 Sep 2021 09:24:35 +0000
Message-ID: <139929.rc719224092@nixpkgs.nixlore.dev>
In-Reply-To: <139929.patch.4d1930a99c70@nixpkgs.nixlore.dev>
References: <139929@nixpkgs.nixlore.dev> <139929.patch.4d1930a99c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139929#discussion_r719224092
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -847,6 +847,8 @@ let
>  
>      frontc = callPackage ../development/ocaml-modules/frontc { };
>  
> +    ocamlformat-rpc-lib = callPackage ../development/ocaml-modules/ocamlformat-rpc-lib { };
> +

This change belongs to the first commit, isn’t it?
