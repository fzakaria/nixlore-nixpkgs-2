From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbrelay: 1.0.1 -> 1.2
Date: Wed, 31 May 2023 21:12:09 +0000
Message-ID: <235262.rc1212320501@nixpkgs.nixlore.dev>
In-Reply-To: <235262.patch.bc10438fd7e0@nixpkgs.nixlore.dev>
References: <235262@nixpkgs.nixlore.dev> <235262.patch.bc10438fd7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235262#discussion_r1212320501
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbrelay/default.nix b/pkgs/os-specific/linux/usbrelay/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, lib, fetchFromGitHub, hidapi, installShellFiles }:
>  stdenv.mkDerivation rec {

Maybe we could take the opportunity of editing this file to update it and use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Cheers.
