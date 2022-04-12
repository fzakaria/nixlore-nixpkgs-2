From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: init at 1.0.9
Date: Tue, 12 Apr 2022 18:23:05 +0000
Message-ID: <167477.rc848745623@nixpkgs.nixlore.dev>
In-Reply-To: <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
References: <167477@nixpkgs.nixlore.dev> <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167477#discussion_r848745623
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -508,6 +508,9 @@ let
>  
>      gapi_ocaml = callPackage ../development/ocaml-modules/gapi-ocaml { };
>  
> +    gen_js_api = callPackage ../development/ocaml-modules/gen_js_api { };
> +    ojs = callPackage ../development/ocaml-modules/gen_js_api/ojs.nix { };

We try do keep this list (locally) sorted. Do you think it’s better to have `ojs` next to its relative `gen_js_api`?
