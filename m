From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrbayes: modernize
Date: Tue, 27 Jul 2021 12:27:52 +0000
Message-ID: <131531.rc677399808@nixpkgs.nixlore.dev>
In-Reply-To: <131531.rc677299788@nixpkgs.nixlore.dev>
References: <131531@nixpkgs.nixlore.dev> <131531.rc677299788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131531#discussion_r677399808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mrbayes/default.nix b/pkgs/applications/science/biology/mrbayes/default.nix
> @@ -1,18 +1,18 @@
> -{lib, stdenv, fetchurl, readline}:
> +{ lib, stdenv, fetchFromGitHub, readline }:
>  
>  stdenv.mkDerivation rec {
> -  # FIXME: replace Makefile so we can build MPI & MAC support
> +  pname = "mrbayes";
> +  version = "3.2.7";

there is not such release on github. assumed this was a typo.
