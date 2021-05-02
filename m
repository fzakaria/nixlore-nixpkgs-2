From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Sun, 02 May 2021 06:33:52 +0000
Message-ID: <111641.rc624640392@nixpkgs.nixlore.dev>
In-Reply-To: <111641.patch.d1503a8c401a@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.patch.d1503a8c401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r624640392
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, ppxlib
> +}:
> +
> +buildDunePackage rec {
> +  pname = "ppx_deriving_cmdliner";
> +  version = "0.6.0";
> +
> +  minimumOCamlVersion = "4.05";

```suggestion
  minimumOCamlVersion = "4.08";
```
