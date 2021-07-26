From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrbayes: modernize
Date: Mon, 26 Jul 2021 09:39:04 +0000
Message-ID: <131531.rc676447868@nixpkgs.nixlore.dev>
In-Reply-To: <131531.patch.108ad942fbd0@nixpkgs.nixlore.dev>
References: <131531@nixpkgs.nixlore.dev> <131531.patch.108ad942fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131531#discussion_r676447868
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mrbayes/default.nix b/pkgs/applications/science/biology/mrbayes/default.nix
> @@ -1,18 +1,34 @@
> [...]
> +{ lib, stdenv, fetchurl, readline }:
> +
> +# FIXME: replace Makefile so we can build MPI & MAC support
>  
>  stdenv.mkDerivation rec {
> -  # FIXME: replace Makefile so we can build MPI & MAC support
> +  pname = "mrbayes";
> +  version = "3.1.2";

Let's update to `3.2.7a` which is the latest release.
