From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bump jitsi-videbridge, jitsi-meet, jicofo
Date: Sat, 13 Feb 2021 10:03:54 +0000
Message-ID: <112957.rc575648305@nixpkgs.nixlore.dev>
In-Reply-To: <112957.patch.6a03a2ffbcdf@nixpkgs.nixlore.dev>
References: <112957@nixpkgs.nixlore.dev> <112957.patch.6a03a2ffbcdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112957#discussion_r575648305
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
> @@ -1,11 +1,11 @@
> -{ pkgs, lib, stdenv, fetchurl, dpkg, jre_headless, nixosTests }:
> +{ lib, stdenv, fetchurl, dpkg, jre_headless, nixosTests }:
>  
>  let
>    pname = "jicofo";
> -  version = "1.0-612";
> +  version = "1.0-692-hf";

Curious, does the hf mean anything?
