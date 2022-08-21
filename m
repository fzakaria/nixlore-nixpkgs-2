From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Sun, 21 Aug 2022 06:28:56 +0000
Message-ID: <187622.rc950794236@nixpkgs.nixlore.dev>
In-Reply-To: <187622.patch.2c19a80ee118@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev> <187622.patch.2c19a80ee118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#discussion_r950794236
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchurl, buildDunePackage, js_of_ocaml-compiler , gen_js_api }:
> +
> +buildDunePackage rec {
> +  pname = "ocaml-vdom";
> +  version = "0.2";
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
