From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gephi: 0.9.6 -> 0.10.1
Date: Tue, 06 Jun 2023 19:43:57 +0000
Message-ID: <218669.rc1220225707@nixpkgs.nixlore.dev>
In-Reply-To: <218669.patch.09966984ebbf@nixpkgs.nixlore.dev>
References: <218669@nixpkgs.nixlore.dev> <218669.patch.09966984ebbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218669#discussion_r1220225707
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/jogl/default.nix b/pkgs/development/java-modules/jogl/default.nix
> @@ -1,6 +1,79 @@
> [...]
> +{ coreutils, lib, stdenv, fetchgit, ant, jdk8, jdk11, git, xorg, udev, libGL, libGLU, mesa, xmlstarlet }:
>  
>  {
> +  jogl_2_4_0 =
> +    let
> +      version = "2.4.0";
> +
> +      gluegen-src = fetchgit {

Looks like this derivation has more than one `src`, therefore, I would suggest to use `srcs`.
