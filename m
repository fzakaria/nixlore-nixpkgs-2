From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Mon, 23 Aug 2021 21:17:51 +0000
Message-ID: <134657.rc694315762@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.2cf8eca5e0b6@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.2cf8eca5e0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r694315762
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rfc7748/default.nix b/pkgs/development/ocaml-modules/rfc7748/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.03";
> +
> +  propagatedBuildInputs = [ zarith ];
> +
> +  doCheck = true;
> +  checkInputs = [ hex ounit ];

hex is not specified as a dependency.
