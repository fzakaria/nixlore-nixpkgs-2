From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 14:40:21 +0000
Message-ID: <139755.rc719476584@nixpkgs.nixlore.dev>
In-Reply-To: <139755.rc719433003@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.rc719433003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719476584
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rdbg/default.nix b/pkgs/development/ocaml-modules/rdbg/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildDunePackage, fetchurl, num, lutils, ounit}:
> +
> +buildDunePackage rec {
> +  pname = "rdbg";
> +  version = "1.196.12";
> +
> +  useDune2 = true;

I didn't know about `minimalOcamlVersion`, I applied this attribute to all `dune2` packages, for `ledit` I used the `meta.broken` attribute.
