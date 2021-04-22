From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Thu, 22 Apr 2021 01:39:08 +0000
Message-ID: <120128.rc618008213@nixpkgs.nixlore.dev>
In-Reply-To: <120128.patch.093b2f8b2608@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.patch.093b2f8b2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r618008213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/termsyn/default.nix b/pkgs/data/fonts/termsyn/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchurl, mkfontscale }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "termsyn";
> +  version = "1.8.7";
> +
> +  src = fetchurl {
> +    url = "https://pilotfiber.dl.sourceforge.net/project/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/termsyn/termsyn-${version}.tar.gz";
```
