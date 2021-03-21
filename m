From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Sun, 21 Mar 2021 11:03:33 +0000
Message-ID: <117096.rc598260803@nixpkgs.nixlore.dev>
In-Reply-To: <117096.rc598218623@nixpkgs.nixlore.dev>
References: <117096@nixpkgs.nixlore.dev> <117096.rc598218623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117096#discussion_r598260803
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {

I took the `comic-neue` derivation as an inspiration.
Using the install phase to move files to their final dedicated places is more true to the semantics of that action IMHO, as that's the actual definition of install. But of course I can move that t postFetch if required.
