From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-lsp: 1.5.0 -> 1.7.0
Date: Tue, 10 Aug 2021 13:22:11 +0000
Message-ID: <133042.rc686013219@nixpkgs.nixlore.dev>
In-Reply-To: <133042.rc686007565@nixpkgs.nixlore.dev>
References: <133042@nixpkgs.nixlore.dev> <133042.rc686007565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133042#discussion_r686013219
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "pp";
> +  version = "1.1.2";
> +
> +  src = fetchzip {
> +    url = "https://github.com/ocaml-dune/pp/releases/download/${version}/pp-${version}.tbz";

I use those quite interchangeably, can you tell me where/when I should use one and not the other ?
