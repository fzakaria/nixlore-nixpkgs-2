From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ink: init at 0.5.3
Date: Sat, 05 Dec 2020 09:58:15 +0000
Message-ID: <105931.rc536636941@nixpkgs.nixlore.dev>
In-Reply-To: <105931.patch.5d94f363c779@nixpkgs.nixlore.dev>
References: <105931@nixpkgs.nixlore.dev> <105931.patch.5d94f363c779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105931#discussion_r536636941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ink/default.nix b/pkgs/tools/misc/ink/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, libinklevel }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ink";
> +  version = "0.5.3";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/${pname}/${pname}-${version}.tar.gz";

Same here.
