From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Mon, 24 May 2021 18:39:24 +0000
Message-ID: <123986.rc638184994@nixpkgs.nixlore.dev>
In-Reply-To: <123986.rc637954417@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.rc637954417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r638184994
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +        ocamlPackages.ppx_deriving_yojson
> +        ocamlPackages.ppx_sexp_conv
> +        ocamlPackages.ppx_jane
> +        ocamlPackages.ppx_expect
> +        ocamlPackages.dune-configurator
> +      ];
> +
> +      buildInputs = [

I’m not sure how to find out which packages a package depends on. I checked the `dune` file in every subpackage, but maybe there’s a more efficient way of doing this? Anyway, I gave it a shot, could you check?
