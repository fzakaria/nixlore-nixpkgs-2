From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Thu, 28 Oct 2021 21:05:09 +0000
Message-ID: <142850.rc738774909@nixpkgs.nixlore.dev>
In-Reply-To: <142850.rc736779876@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.rc736779876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r738774909
X-GitHub-Login: kubukoz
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

How would you change it so it's clearer that they aren't?
