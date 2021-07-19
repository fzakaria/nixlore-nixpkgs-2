From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml packages/hacl star
Date: Mon, 19 Jul 2021 08:57:35 +0000
Message-ID: <130277.rc672116799@nixpkgs.nixlore.dev>
In-Reply-To: <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev> <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277#discussion_r672116799
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -0,0 +1,51 @@
> [...]
> +    url = "https://github.com/project-everest/hacl-star/releases/download/ocaml-v${version}/hacl-star.${version}.tar.gz";
> +    sha256 = "1wp27vf0g43ggs7cv85hpa62jjvzkwzzg5rfznbwac6j6yr17zc7";
> +    stripRoot = false;
> +  };
> +
> +  sourceRoot = "./source/raw";
> +
> +  minimalOcamlVersion = "4.05";

This has no effect. (OCaml has a capital C).
