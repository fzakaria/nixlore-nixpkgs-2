From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Mon, 20 Sep 2021 12:22:48 +0000
Message-ID: <138519.rc712115647@nixpkgs.nixlore.dev>
In-Reply-To: <138519.rc711807735@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.rc711807735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r712115647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,57 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, enableParallelBuilding ? true

You can set cores to 1 in nix.conf to disable parallel building. Please remove this.
