From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Wed, 27 Apr 2022 13:52:26 +0000
Message-ID: <170569.rc859828556@nixpkgs.nixlore.dev>
In-Reply-To: <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r859828556
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
> @@ -0,0 +1,46 @@
> +{ binutils-unwrapped, fetchFromSourcehut, git, harec, lib, makeWrapper, openssh
> +, qbe, scdoc, stdenv, }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hare";
> +  version = "2022042601";

Quoting [the manual](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming):

> If a package is not a release but a commit from a repository, then the `version` attribute must be the date of that (fetched) commit. The date must be in "`unstable-YYYY-MM-DD`" format.
