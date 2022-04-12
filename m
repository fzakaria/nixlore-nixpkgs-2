From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: init at 1.0.9
Date: Tue, 12 Apr 2022 18:21:58 +0000
Message-ID: <167477.rc848744138@nixpkgs.nixlore.dev>
In-Reply-To: <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
References: <167477@nixpkgs.nixlore.dev> <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167477#discussion_r848744138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gen_js_api/ojs.nix b/pkgs/development/ocaml-modules/gen_js_api/ojs.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ojs";
> +
> +  inherit (gen_js_api) version src;
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  propagatedBuildInputs = [ js_of_ocaml-compiler ];

Are you sure this needs to be propagated?
