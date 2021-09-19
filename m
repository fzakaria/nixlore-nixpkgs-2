From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 21:45:16 +0000
Message-ID: <138519.rc711807595@nixpkgs.nixlore.dev>
In-Reply-To: <138519.patch.d6178b0465af@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.patch.d6178b0465af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711807595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,57 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, enableParallelBuilding ? true
> +, guile
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "camlboot";

Please use pname + version.
