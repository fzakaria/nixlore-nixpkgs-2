From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 01 Feb 2022 22:10:22 +0000
Message-ID: <157756.rc797078349@nixpkgs.nixlore.dev>
In-Reply-To: <157756.patch.e67ee13da761@nixpkgs.nixlore.dev>
References: <157756@nixpkgs.nixlore.dev> <157756.patch.e67ee13da761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157756#discussion_r797078349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/skeinrepo.nix b/pkgs/development/python-modules/skein/skeinrepo.nix
> @@ -1,9 +1,9 @@
>  { autoPatchelfHook, lib, maven, stdenv, src, version }:
>  
>  stdenv.mkDerivation rec {
> -  name = "skein-${version}-maven-repo";
> +  pname = "skein-maven-repo";
>  
> -  inherit src;

this one shhould probably be undone.

It's a FOD, so the derivation name changing will influence the sha256
