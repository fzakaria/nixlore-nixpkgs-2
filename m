From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devilutionx: 1.2.1 -> 1.3.0
Date: Sun, 07 Nov 2021 17:04:55 +0000
Message-ID: <144569.rc744287688@nixpkgs.nixlore.dev>
In-Reply-To: <144569.patch.573849ce89f5@nixpkgs.nixlore.dev>
References: <144569@nixpkgs.nixlore.dev> <144569.patch.573849ce89f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144569#discussion_r744287688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smpq/default.nix b/pkgs/applications/misc/smpq/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl, cmake, StormLib }:
> +
> +stdenv.mkDerivation {
> +  pname = "smpq";
> +  version = "1.6";
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/smpq/trunk/1.6/+download/smpq_1.6.orig.tar.gz";

The version number should be substituted.
