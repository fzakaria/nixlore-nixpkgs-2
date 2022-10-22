From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Update dependencies for Coccinelle
Date: Sat, 22 Oct 2022 16:34:16 +0000
Message-ID: <197184.rc1002526411@nixpkgs.nixlore.dev>
In-Reply-To: <197184.patch.75ef7c1f8ea7@nixpkgs.nixlore.dev>
References: <197184@nixpkgs.nixlore.dev> <197184.patch.75ef7c1f8ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197184#discussion_r1002526411
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdcompat/default.nix b/pkgs/development/ocaml-modules/stdcompat/default.nix
> @@ -1,29 +1,28 @@
> [...]
> -    sha256 = "sha256:01y67rndjlzfp5zq0gbqpg9skqq2hfbvhbq9lfhhk5xidr98sfj8";
> +    sha256 = "sha256-DKQGd4nnIN6SPls6hcA/2Jvc7ivYNpeMU6rYsVc1ClU=";
>    };
>  
> -  nativeBuildInputs = [ ocaml findlib ];
> +  nativeBuildInputs = [
> +    findlib
> +  ];

This (`findlib`) seems redundant here.
