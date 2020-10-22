From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:17:04 +0000
Message-ID: <100660.rc510152863@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510152863
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +Regardless of which strategy is chosen above, the step to build the derivation is the same.
> +
> +```nix
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib
> +, maven ? pkgs.maven, callPackage ? pkgs.callPackage }:
> +# pick a repository derivation, here we will use buildMaven
> +let repository = callPackage ./build-maven-repository.nix { };

Excellent, much better now.
