From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: 5.0.0-rc1 -> 5.0.0
Date: Fri, 16 Dec 2022 09:25:55 +0000
Message-ID: <206361.rc1050533834@nixpkgs.nixlore.dev>
In-Reply-To: <206361.patch.72d1d74b523a@nixpkgs.nixlore.dev>
References: <206361@nixpkgs.nixlore.dev> <206361.patch.72d1d74b523a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206361#discussion_r1050533834
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/5.0.nix b/pkgs/development/compilers/ocaml/5.0.nix
> @@ -1,9 +1,9 @@
> [...]
> -  patch_version = "0-rc1";
> +  patch_version = "0";
>    src = fetchTarball {
> -    url = "https://caml.inria.fr/pub/distrib/ocaml-5.0/ocaml-5.0.0~rc1.tar.xz";
> -    sha256 = "sha256:1ql9rmh2g9fhfv99vk9sdca1biiin32vi4idgdgl668n0vb8blw8";
> +    url = "https://caml.inria.fr/pub/distrib/ocaml-5.0/ocaml-5.0.0.tar.xz";
> +    sha256 = "sha256:1p0p8wldrnbr61wfy3x4122017g4k5gjvfwlg3mvlqn8r2fxn2m5";
>    };

Please remove `src`; just keep the `sha256` attribute.
