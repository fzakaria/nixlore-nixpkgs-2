From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 13:32:08 +0000
Message-ID: <142950.rc736544082@nixpkgs.nixlore.dev>
In-Reply-To: <142950.rc736471864@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.rc736471864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736544082
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/coin/default.nix b/pkgs/development/ocaml-modules/coin/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "1vj1cp1j5pfxxdz3bmd9s28mabgvg1cbsa1pwn1k3vjg23vfizjd";
> +  };
> +
> +  useDune2 = true;
> +
> +  nativeBuildInputs = [ menhir ];
> +
> +  doCheck = false; # FIXME: Cannot find file topfind.

Done
