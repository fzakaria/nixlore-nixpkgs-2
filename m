From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Wed, 02 Jun 2021 14:12:30 +0000
Message-ID: <123986.rc644003762@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r644003762
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ocamlPackages.toml
> +    ocamlPackages.cohttp-lwt-unix
> +    ocamlPackages.opium
> +    ocamlPackages.textutils
> +    ocamlPackages.jst-config
> +    ocamlPackages.parany
> +    combyKernel
> +  ];

opam file also lists:

* conduit-lwt-unix
* hack_parallel
* lwt_react
* tls

Maybe there are optional dependencies as well? It lists the system dependencies gmp, libev as well…
