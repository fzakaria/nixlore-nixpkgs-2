From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Wed, 16 Aug 2023 18:20:37 +0000
Message-ID: <248155.rc1296278866@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1291129152@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1291129152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1296278866
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ocaml-protoc-plugin";
> +  version = "4.3.1";
> +
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "4.13";
> +

I don’t see how this relate to reproducibility. It’s a matter of maintenance: when the default version of dune is updated, there will be specific work to do for this derivation. This extra work seems unnecessary and can be avoided right now.

About `minimalOCamlVersion`, the manual spells it correctly.
