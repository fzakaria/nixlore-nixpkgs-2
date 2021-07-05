From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 05 Jul 2021 21:19:32 +0000
Message-ID: <129359.rc664129620@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.f339344359c9@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.f339344359c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664129620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/irssi/fish/default.nix b/pkgs/applications/networking/irc/irssi/fish/default.nix
> @@ -1,11 +1,12 @@
>  { lib, stdenv, fetchurl, irssi, gmp, automake, autoconf, libtool, openssl, glib, pkg-config }:
>  
>  stdenv.mkDerivation rec {
> -  name = "fish-irssi-20130413-e98156bebd";
> +  pname = "fish-irssi";
> +  version = "unstable-20130413-e98156bebd";
>  
>    src = fetchurl {

unrelated: this should use fetchFromGitHub.
