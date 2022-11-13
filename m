From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LD_PRELOAD mimalloc in musl native stdenv
Date: Sun, 13 Nov 2022 14:19:34 +0000
Message-ID: <192281.rc1020910832@nixpkgs.nixlore.dev>
In-Reply-To: <192281.rc1020033992@nixpkgs.nixlore.dev>
References: <192281@nixpkgs.nixlore.dev> <192281.rc1020033992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192281#discussion_r1020910832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimalloc/minimal.nix b/pkgs/development/libraries/mimalloc/minimal.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "mimalloc-minimal";
> +  version = "2.0.5";
> +
> +  src = fetchurl {

Hum, well noted.
