From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ppx_deriving_yaml: init at 0.1.0
Date: Wed, 13 Oct 2021 06:55:47 +0000
Message-ID: <139635.rc727753017@nixpkgs.nixlore.dev>
In-Reply-To: <139635.patch.566fe6994ff1@nixpkgs.nixlore.dev>
References: <139635@nixpkgs.nixlore.dev> <139635.patch.566fe6994ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139635#discussion_r727753017
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "ppx_deriving_yaml";
> +  version = "0.1.0";
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
