From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/servers: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 14:36:11 +0000
Message-ID: <138526.rc711754531@nixpkgs.nixlore.dev>
In-Reply-To: <138526.rc711745580@nixpkgs.nixlore.dev>
References: <138526@nixpkgs.nixlore.dev> <138526.rc711745580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138526#discussion_r711754531
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, apacheHttpd }:
> +{ lib, stdenv, fetchFromGitHub, apacheHttpd }:

is fixed
