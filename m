From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bump jitsi-videbridge, jitsi-meet, jicofo
Date: Sat, 13 Feb 2021 12:57:19 +0000
Message-ID: <112957.rc575664277@nixpkgs.nixlore.dev>
In-Reply-To: <112957.rc575648305@nixpkgs.nixlore.dev>
References: <112957@nixpkgs.nixlore.dev> <112957.rc575648305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112957#discussion_r575664277
X-GitHub-Login: ghost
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

I wondered about this too. I noticed the following things:

- Since the first "-hf" package, there were no more non-"-hf" packages
- The "-hf" packages are in the same "stable" directory

While looking at this again I noticed there are actually releases in the GitHub repositories, so I will change to the latest release (which is synchronized across repositories) instead of the latest package on their server.
