From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ink: init at 0.5.3
Date: Sat, 05 Dec 2020 09:58:00 +0000
Message-ID: <105931.rc536636659@nixpkgs.nixlore.dev>
In-Reply-To: <105931.patch.17c02c8c1129@nixpkgs.nixlore.dev>
References: <105931@nixpkgs.nixlore.dev> <105931.patch.17c02c8c1129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105931#discussion_r536636659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinklevel/default.nix b/pkgs/development/libraries/libinklevel/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, pkg-config, libusb1 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libinklevel";
> +  version = "0.9.3";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/${pname}/${pname}-${version}.tar.gz";

Please use the mirror://sourceforge format.
