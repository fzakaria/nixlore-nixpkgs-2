From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 26 Aug 2021 11:58:16 +0000
Message-ID: <134657.rc696559478@nixpkgs.nixlore.dev>
In-Reply-To: <134657.rc696558302@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.rc696558302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r696559478
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, fetchurl
> +, ocaml
> +
> +, alcotest
> +, cstruct
> +, mirage-crypto
> +
> +, withFreestanding ? false

Okay, then I'll leave `freestanding` support for a separate PR.
