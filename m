From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:39:25 +0000
Message-ID: <134657.rc692174703@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.09c67b7232a8@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.09c67b7232a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692174703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/noise/default.nix b/pkgs/development/ocaml-modules/noise/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    callipyge
> +    chacha
> +    digestif
> +    lwt
> +    nocrypto
> +    ppx_let
> +    rfc7748
> +    tweetnacl

How does this depend on `tweetnacl`? If it's optional, I'd prefer to not use it.
