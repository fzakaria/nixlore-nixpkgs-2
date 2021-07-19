From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml packages/hacl star
Date: Mon, 19 Jul 2021 07:34:20 +0000
Message-ID: <130277.rc672054126@nixpkgs.nixlore.dev>
In-Reply-To: <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev> <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277#discussion_r672054126
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -0,0 +1,64 @@
> [...]
> +    };
> +  */
> +
> +  src = builtins.fetchurl {
> +    url = "https://github.com/project-everest/hacl-star/releases/download/ocaml-v${version}/hacl-star.${version}.tar.gz";
> +    sha256 = "0iybh7nnxyf4r97px2154a2p534cxvlwxgrzi5lq7hh5mpvx6ykb";
> +  };
> +  sourceRoot = ".";

If you set the `sourceRoot` to "raw", other things will become cleaner.
