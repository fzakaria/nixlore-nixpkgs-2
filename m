From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocaml-ng.ocamlPackages=5F5=5F0.ocaml:_init_at_5?= =?utf-8?q?.0.0-=CE=B21?=
Date: Mon, 17 Oct 2022 00:25:01 +0000
Message-ID: <196150.rc996533482@nixpkgs.nixlore.dev>
In-Reply-To: <196150.patch.001ff479f072@nixpkgs.nixlore.dev>
References: <196150@nixpkgs.nixlore.dev> <196150.patch.001ff479f072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196150#discussion_r996533482
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/5.0.nix b/pkgs/development/compilers/ocaml/5.0.nix
> @@ -0,0 +1,9 @@
> +import ./generic.nix {
> +  major_version = "5";
> +  minor_version = "0";
> +  patch_version = "0-beta1";
> +  src = fetchTarball {
> +    url = "https://caml.inria.fr/pub/distrib/ocaml-5.0/ocaml-5.0.0~beta1.tar.xz";

Don't we prefer github url ?
