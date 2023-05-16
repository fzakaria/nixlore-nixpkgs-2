From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmarkit: init at 0.1.0
Date: Tue, 16 May 2023 06:15:20 +0000
Message-ID: <231756.rc1194662519@nixpkgs.nixlore.dev>
In-Reply-To: <231756.rc1194381330@nixpkgs.nixlore.dev>
References: <231756@nixpkgs.nixlore.dev> <231756.rc1194381330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231756#discussion_r1194662519
X-GitHub-Login: ulrikstrid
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

The `bin` seems to be built either way?

`nix run github:nixos/nixpkgs/master#ocamlPackages.cmarkit -- --help`
