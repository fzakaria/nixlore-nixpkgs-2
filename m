From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ppx_deriving_yaml: init at 0.1.0
Date: Fri, 01 Oct 2021 19:58:10 +0000
Message-ID: <139635.rc720507109@nixpkgs.nixlore.dev>
In-Reply-To: <139635.rc717066941@nixpkgs.nixlore.dev>
References: <139635@nixpkgs.nixlore.dev> <139635.rc717066941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139635#discussion_r720507109
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "ppx_deriving_yaml";
> +  version = "0.1.0";
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.07";

The suggestion to fix the spelling still holds.
