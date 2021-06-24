From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 17:00:43 +0000
Message-ID: <126721.rc658128066@nixpkgs.nixlore.dev>
In-Reply-To: <126721.patch.aef22d773511@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.patch.aef22d773511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658128066
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    bz2
> +    camlzip
> +    ocaml_extlib
> +    ocamlgraph
> +    stdlib-shims
> +  ];
> +
> +  nativeCheckInputs = [

What is this `nativeCheckInputs` attribute? Looks like dead code.
