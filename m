From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cmdliner: Use the upstream Makefile build rules
Date: Tue, 05 Apr 2022 15:07:52 +0000
Message-ID: <166150.rc842900603@nixpkgs.nixlore.dev>
In-Reply-To: <166150.patch.75457f3ad9ca@nixpkgs.nixlore.dev>
References: <166150@nixpkgs.nixlore.dev> <166150.patch.75457f3ad9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166150#discussion_r842900603
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
> @@ -1,35 +1,27 @@
> [...]
> -    sha256 = "18jqphjiifljlh9jg8zpl6310p3iwyaqphdkmf89acyaix0s4kj1";
> -  }
> -; in
> -
> -stdenv.mkDerivation rec {
> -  name = "ocaml${ocaml.version}-${pname}-${version}";
> -  inherit (param) version;
> +  minimalOCamlVersion = "4.03";

This attribute is not used, is it?
