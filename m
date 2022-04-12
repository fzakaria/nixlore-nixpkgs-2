From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: init at 1.0.9
Date: Tue, 12 Apr 2022 18:21:40 +0000
Message-ID: <167477.rc848743738@nixpkgs.nixlore.dev>
In-Reply-To: <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
References: <167477@nixpkgs.nixlore.dev> <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167477#discussion_r848743738
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gen_js_api/default.nix b/pkgs/development/ocaml-modules/gen_js_api/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1qx6if1avr484bl9x1h0cksdc6gqw5i4pwzdr27h46hppnnvi8y8";
> +  };
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  propagatedBuildInputs = [ ojs ppxlib ];
> +  checkInputs = [ js_of_ocaml-compiler ];

This does not seem accurate: `nodejs` is missing.
