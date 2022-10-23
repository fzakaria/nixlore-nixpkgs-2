From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ocamlPackages.ppxlib: 0.24.0 -> 0.28.0
Date: Sun, 23 Oct 2022 12:29:57 +0000
Message-ID: <195515.rc1002702669@nixpkgs.nixlore.dev>
In-Reply-To: <195515.rc1002463909@nixpkgs.nixlore.dev>
References: <195515@nixpkgs.nixlore.dev> <195515.rc1002463909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195515#discussion_r1002702669
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -571,7 +573,9 @@ let
>  
>      gapi-ocaml = callPackage ../development/ocaml-modules/gapi-ocaml { };
>  
> -    gen_js_api = callPackage ../development/ocaml-modules/gen_js_api { };
> +    gen_js_api = callPackage ../development/ocaml-modules/gen_js_api {
> +      ppxlib = ppxlib.override { version = "0.24.0"; };

Done.
