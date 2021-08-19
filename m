From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: 5.5.2.5 -> 5.5.2.11
Date: Thu, 19 Aug 2021 19:53:56 +0000
Message-ID: <134393.rc692440132@nixpkgs.nixlore.dev>
In-Reply-To: <134393.rc692425856@nixpkgs.nixlore.dev>
References: <134393@nixpkgs.nixlore.dev> <134393.rc692425856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134393#discussion_r692440132
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
> @@ -1,40 +1,45 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchurl, cctools, fixDarwinDylibNames }:
>  
>  stdenv.mkDerivation rec {
>  
>    pname = "lp_solve";

Ah, but it was already merged. I think it's ok to leave there for now until a future update?
