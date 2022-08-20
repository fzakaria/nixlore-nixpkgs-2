From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Sat, 20 Aug 2022 18:15:14 +0000
Message-ID: <172194.rc950725475@nixpkgs.nixlore.dev>
In-Reply-To: <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r950725475
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api }:
> +
> +buildDunePackage rec {
> +  pname = "promise_jsoo";
> +  version = "0.3.1";
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
