From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Wed, 08 Jul 2020 07:16:34 +0000
Message-ID: <92675.rc451331778@nixpkgs.nixlore.dev>
In-Reply-To: <92675@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#discussion_r451331778
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1101,6 +1101,8 @@ let
>        then janeStreet.ppx_variants_conv
>        else callPackage ../development/ocaml-modules/janestreet/ppx-variants-conv.nix {};
>  
> +    ppx_yojson_conv_lib = callPackage ../development/ocaml-modules/janestreet/ppx-yojson-conv-lib.nix {};

Why is this file there, rather than at `ocaml-modules/ppx_yojson_conv_lib/default.nix`?
