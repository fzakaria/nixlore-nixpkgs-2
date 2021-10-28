From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Thu, 28 Oct 2021 21:14:59 +0000
Message-ID: <142850.rc738780575@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc736779876@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc736779876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r738780575
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, coreutils, lib, installShellFiles, system, zlib, autoPatchelfHook, makeSetupHook, fetchurl }:
> +
> +let
> +  version = "0.0.7";
> +  assets = {

Well, I don't know. After all, the filename is not versioned, only the full URL. And copying it would be wasteful and not smart.

For now, forget it.
