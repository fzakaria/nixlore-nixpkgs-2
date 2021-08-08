From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-lsp: 1.5.0 -> 1.7.0
Date: Sun, 08 Aug 2021 18:57:25 +0000
Message-ID: <133042.rc684815023@nixpkgs.nixlore.dev>
In-Reply-To: <133042.rc684806122@nixpkgs.nixlore.dev>
References: <133042@nixpkgs.nixlore.dev> <133042.rc684806122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133042#discussion_r684815023
X-GitHub-Login: symphorien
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

done
