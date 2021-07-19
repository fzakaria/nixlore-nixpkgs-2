From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml packages/hacl star
Date: Mon, 19 Jul 2021 09:08:35 +0000
Message-ID: <130277.rc672124664@nixpkgs.nixlore.dev>
In-Reply-To: <130277.rc672117991@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev> <130277.rc672117991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277#discussion_r672124664
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Auto-generated low-level OCaml bindings for EverCrypt/HACL*";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.ulrikstrid ];
> +    platforms = ocaml.meta.platforms or [ ];

Okay, I just copied from another package
