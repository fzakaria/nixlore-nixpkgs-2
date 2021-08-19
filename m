From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:29:38 +0000
Message-ID: <134657.rc692165782@nixpkgs.nixlore.dev>
In-Reply-To: <134657.r734057785@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.r734057785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692165782
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tweetnacl/default.nix b/pkgs/development/ocaml-modules/tweetnacl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, hex
> +, ocplib-endian
> +, zarith
> +}:
> +
> +buildDunePackage {
> +  pname = "tweetnacl";
> +  version = "unstable-2018-04-24";

Is adding a library which has been unmaintained for 3 years and has never been published to OPAM really necessary? 😐
