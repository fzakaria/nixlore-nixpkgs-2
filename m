From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-lsp: 1.5.0 -> 1.7.0
Date: Sun, 08 Aug 2021 17:34:08 +0000
Message-ID: <133042.rc684806122@nixpkgs.nixlore.dev>
In-Reply-To: <133042.patch.8aa233f4ae30@nixpkgs.nixlore.dev>
References: <133042@nixpkgs.nixlore.dev> <133042.patch.8aa233f4ae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133042#discussion_r684806122
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, lib
> +}:
> +
> +buildDunePackage rec {
> +  pname = "pp";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {

You can use the tarball from `https://github.com/ocaml-dune/pp/releases/download/1.1.2/pp-1.1.2.tbz` as source; it includes correct version information.
