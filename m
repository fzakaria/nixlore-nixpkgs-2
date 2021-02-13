From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bump jitsi-videbridge, jitsi-meet, jicofo
Date: Sat, 13 Feb 2021 02:43:34 +0000
Message-ID: <112957.rc575608441@nixpkgs.nixlore.dev>
In-Reply-To: <112957.patch.6a03a2ffbcdf@nixpkgs.nixlore.dev>
References: <112957@nixpkgs.nixlore.dev> <112957.patch.6a03a2ffbcdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112957#discussion_r575608441
X-GitHub-Login: ryantm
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
> +  version = "1.0-692-hf-1";

It looks like this version with the `-1` is at the end is inconsistent with what's going on with `jitsi-videobridge2`. Is the `-1` part of the version or not? Looking through https://download.jitsi.org/stable/ it looks like all releases of jicofo end with -1_all, so I think the way we had it before makes more sense.
