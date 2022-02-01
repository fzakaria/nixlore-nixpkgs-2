From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 01 Feb 2022 22:39:07 +0000
Message-ID: <157756.rc797104441@nixpkgs.nixlore.dev>
In-Reply-To: <157756.rc797078349@nixpkgs.nixlore.dev>
References: <157756@nixpkgs.nixlore.dev> <157756.rc797078349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157756#discussion_r797104441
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

Oh wait, sorry. I'm mixing things up again. The content should be the same. It's just that the build will have to be re-computed for nix to be happy. This is fine.
