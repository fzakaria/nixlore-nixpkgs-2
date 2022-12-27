From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: etc
Date: Tue, 27 Dec 2022 18:46:34 +0000
Message-ID: <173112.rc1057849356@nixpkgs.nixlore.dev>
In-Reply-To: <173112.patch.a02ad76640b3@nixpkgs.nixlore.dev>
References: <173112@nixpkgs.nixlore.dev> <173112.patch.a02ad76640b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173112#discussion_r1057849356
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -82,7 +82,8 @@ self = stdenv.mkDerivation {
>  
>    passthru = {
>      inherit coq-version;
> -    inherit ocamlPackages ocamlBuildInputs ocamlNativeBuildInputs;
> +    inherit ocamlPackages ocamlNativeNuildInputs;

typo, fix in https://github.com/NixOS/nixpkgs/pull/207995
