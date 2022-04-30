From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Sat, 30 Apr 2022 17:15:29 +0000
Message-ID: <171019.rc862377694@nixpkgs.nixlore.dev>
In-Reply-To: <171019.rc862375191@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.rc862375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r862377694
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +    findlib
> +    menhir
> +    ocaml_pcre
> +    parmap
> +    stdcompat
> +    python3
> +    ncurses
> +    pkg-config

it turns out, all of them are `nativeBuildInputs`
