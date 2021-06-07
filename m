From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.octavius: 0.2.0 -> 1.2.2
Date: Mon, 07 Jun 2021 15:14:28 +0000
Message-ID: <125891.rc646686240@nixpkgs.nixlore.dev>
In-Reply-To: <125891.patch.0506e465a156@nixpkgs.nixlore.dev>
References: <125891@nixpkgs.nixlore.dev> <125891.patch.0506e465a156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125891#discussion_r646686240
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/octavius/default.nix b/pkgs/development/ocaml-modules/octavius/default.nix
> @@ -1,24 +1,23 @@
> [...]
> +  version = "1.2.2";
>  
> -stdenv.mkDerivation {
> -  name = "ocaml${ocaml.version}-octavius-0.2.0";
>    src = fetchurl {
> -    url = "https://github.com/ocaml-doc/octavius/releases/download/v0.2.0/octavius-0.2.0.tbz";
> -    sha256 = "02milzzlr4xk5aymg2fjz27f528d5pyscqvld3q0dm41zcpkz5ml";
> +    url = "https://github.com/ocaml-doc/octavius/archive/refs/tags/v${version}.tar.gz";

Please use `fetchzip` or `fetchFromGitHub`.
