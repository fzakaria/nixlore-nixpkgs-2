From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmarkit: init at 0.1.0
Date: Mon, 15 May 2023 21:29:47 +0000
Message-ID: <231756.rc1194381330@nixpkgs.nixlore.dev>
In-Reply-To: <231756.patch.7df635418706@nixpkgs.nixlore.dev>
References: <231756@nixpkgs.nixlore.dev> <231756.patch.7df635418706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231756#discussion_r1194381330
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmarkit/default.nix b/pkgs/development/ocaml-modules/cmarkit/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    topkg
> +    cmdliner
> +  ];
> +
> +  strictDeps = true;
> +
> +  inherit (topkg) buildPhase installPhase;

why not enable the `cmdliner` build too? https://github.com/dbuenzli/cmarkit/blob/b20bdae5dbf3a4b50e150562eb8194a626d05271/opam#L50-L51
