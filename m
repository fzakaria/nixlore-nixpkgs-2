From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dbf: init at 1.1.0
Date: Wed, 05 Jan 2022 11:33:55 +0000
Message-ID: <153488.rc778749912@nixpkgs.nixlore.dev>
In-Reply-To: <153488.patch.1e2882510906@nixpkgs.nixlore.dev>
References: <153488@nixpkgs.nixlore.dev> <153488.patch.1e2882510906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153488#discussion_r778749912
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -252,6 +252,8 @@ let
>  
>      dap =  callPackage ../development/ocaml-modules/dap { };
>  
> +    dbf =  callPackage ../development/ocaml-modules/dbf { };
> +

Please keep the attributes (locally) sorted in alphabetical order.
