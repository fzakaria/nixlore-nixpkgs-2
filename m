From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysides: new package for darwin
Date: Wed, 02 Feb 2022 09:44:48 +0000
Message-ID: <155053.rc797427450@nixpkgs.nixlore.dev>
In-Reply-To: <155053.rc797291617@nixpkgs.nixlore.dev>
References: <155053@nixpkgs.nixlore.dev> <155053.rc797291617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155053#discussion_r797427450
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mysides/default.nix b/pkgs/os-specific/darwin/mysides/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, libarchive, p7zip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mysides";
> +  version = "1.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mosen/mysides/releases/download/v${version}/mysides-${version}.pkg";

I haven't been able to get this built on my machine. Beside that I thought it's easier to install by all the people that have not installed the full XCode version, without that the build simply fails, right?
