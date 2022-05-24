From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rex: init at 1.13.4
Date: Tue, 24 May 2022 19:42:18 +0000
Message-ID: <173454.rc880887485@nixpkgs.nixlore.dev>
In-Reply-To: <173454.patch.4f0cf3d6787d@nixpkgs.nixlore.dev>
References: <173454@nixpkgs.nixlore.dev> <173454.patch.4f0cf3d6787d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173454#discussion_r880887485
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rex/default.nix b/pkgs/tools/system/rex/default.nix
> @@ -0,0 +1,53 @@
> +{ pkgs, lib, fetchurl, perlPackages }:
> +
> +perlPackages.buildPerlPackage rec {
> +  pname = "Rex";
> +  version = "1.13.4";
> +  src = fetchurl {
> +    url = "mirror://cpan/authors/id/F/FE/FERKI/Rex-1.13.4.tar.gz";

might make sense to soft-code the version, e.g. `mirror://cpan/authors/id/F/FE/FERKI/Rex-${version}.tar.gz`
