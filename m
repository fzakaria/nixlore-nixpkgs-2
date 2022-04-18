From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gd4o: init at 1.0a5
Date: Mon, 18 Apr 2022 20:27:33 +0000
Message-ID: <169226.rc852390251@nixpkgs.nixlore.dev>
In-Reply-To: <169226.patch.882480503057@nixpkgs.nixlore.dev>
References: <169226@nixpkgs.nixlore.dev> <169226.patch.882480503057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169226#discussion_r852390251
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -435,6 +435,8 @@ let
>  
>      functory = callPackage ../development/ocaml-modules/functory { };
>  
> +    gd4o = callPackage ../development/ocaml-modules/gd4o { };

I guess this should be called `gd`.
