From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cduce: init at 0.7.0-rc11
Date: Fri, 14 Oct 2022 20:24:11 +0000
Message-ID: <196049.rc996112258@nixpkgs.nixlore.dev>
In-Reply-To: <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
References: <196049@nixpkgs.nixlore.dev> <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196049#discussion_r996112258
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cduce/types.nix b/pkgs/development/ocaml-modules/cduce/types.nix
> @@ -0,0 +1,27 @@
> [...]
> +  common = import ./common.nix {
> +    inherit lib;
> +  };
> +in
> +buildDunePackage rec {
> +  pname = "cduce-types";
> +
> +  minimalOCamlVersion = "4.04.2";

opam file say 4.07.0 but it can be build on lower bound so I just put the lower bound that compile.
