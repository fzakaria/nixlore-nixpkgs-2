From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gephi: 0.9.6 -> 0.10.1
Date: Wed, 07 Jun 2023 20:32:53 +0000
Message-ID: <218669.rc1222125954@nixpkgs.nixlore.dev>
In-Reply-To: <218669.rc1220225707@nixpkgs.nixlore.dev>
References: <218669@nixpkgs.nixlore.dev> <218669.rc1220225707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218669#discussion_r1222125954
X-GitHub-Login: avdv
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

Thank you, TIL.
