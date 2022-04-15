From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: init at 1.0.9
Date: Fri, 15 Apr 2022 05:42:39 +0000
Message-ID: <167477.rc851072391@nixpkgs.nixlore.dev>
In-Reply-To: <167477.rc848745623@nixpkgs.nixlore.dev>
References: <167477@nixpkgs.nixlore.dev> <167477.rc848745623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167477#discussion_r851072391
X-GitHub-Login: bcc32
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

No strong opinion.  My thinking was just that it seems unlike you'd want to use Ojs without using gen_js_api, and they're built out of the same repo anyway, but it's probably just better to move it to be consistent.
