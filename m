From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.torch:_0.12_=E2=86=92_0.13?=
Date: Mon, 23 Aug 2021 04:21:23 +0000
Message-ID: <135346.rc693642201@nixpkgs.nixlore.dev>
In-Reply-To: <135346.patch.dd55b935fd67@nixpkgs.nixlore.dev>
References: <135346@nixpkgs.nixlore.dev> <135346.patch.dd55b935fd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135346#discussion_r693642201
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/torch/default.nix b/pkgs/development/ocaml-modules/torch/default.nix
> @@ -17,17 +17,17 @@
> [...]
>    pname = "torch";
> -  version = "0.12";
> +  version = "0.13";
>  
>    useDune2 = true;
>  
> -  minimumOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.08";

kinda seems these [have identical semantics](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/build-support/ocaml/dune.nix#L7-L8)... is one preferred over the other?
