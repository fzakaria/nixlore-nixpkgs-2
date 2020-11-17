From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Treewide: change all occurrences of "name" to "pname-version"
Date: Tue, 17 Nov 2020 12:27:26 +0000
Message-ID: <104045.rc525115979@nixpkgs.nixlore.dev>
In-Reply-To: <104045.rc525109090@nixpkgs.nixlore.dev>
References: <104045@nixpkgs.nixlore.dev> <104045.rc525109090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104045#discussion_r525115979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackmix/default.nix b/pkgs/applications/audio/jackmix/default.nix
> @@ -1,9 +1,11 @@
>  { stdenv, fetchurl, pkgconfig, sconsPackages, qt4, lash, libjack2, jack ? libjack2, alsaLib }:
>  
>  stdenv.mkDerivation {
> -  name = "jackmix-0.5.2";
> +  pname = "jackmix";
> +  version = "0.5.2";
> +
>    src = fetchurl {

It would change the final output. I am not trying to do this here and now.
