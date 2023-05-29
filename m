From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_yojson_conv_lib: 0.15.0 -> 0.16.0
Date: Mon, 29 May 2023 09:46:05 +0000
Message-ID: <234706.rc1209136041@nixpkgs.nixlore.dev>
In-Reply-To: <234706.patch.22e9411b5a7c@nixpkgs.nixlore.dev>
References: <234706@nixpkgs.nixlore.dev> <234706.patch.22e9411b5a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234706#discussion_r1209136041
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_yojson_conv_lib/default.nix b/pkgs/development/ocaml-modules/ppx_yojson_conv_lib/default.nix
> @@ -2,17 +2,15 @@
> [...]
>    pname = "ppx_yojson_conv_lib";
> -  version = "0.15.0";
> +  version = "0.16.0";
>  
> -  useDune2 = true;
> -
> -  minimumOCamlVersion = "4.02.3";
> +  minimalOCamlVersion = "4.14";

This constraint seems unnecessarily strict.
