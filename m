From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Mon, 23 Aug 2021 21:07:29 +0000
Message-ID: <134657.rc694309522@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.3d3d421f5889@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.3d3d421f5889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r694309522
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, cstruct
> +, mirage-crypto
> +}:
> +
> +buildDunePackage rec {
> +  pname = "chacha";
> +  version = "1.0.0";
> +

`chaca` has support for `ocaml-freestanding`. You can grep `pkgs/development/ocaml-modules` for inspiration if you want to add it (it's not a hard requirement though).
