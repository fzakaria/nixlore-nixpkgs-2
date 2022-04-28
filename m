From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Thu, 28 Apr 2022 14:08:12 +0000
Message-ID: <170569.rc860937291@nixpkgs.nixlore.dev>
In-Reply-To: <170569.rc859828556@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.rc859828556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r860937291
X-GitHub-Login: ghost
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

Noted, sorry for this one. I should be able to read on my own. '^^
