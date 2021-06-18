From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvori: init at 210412
Date: Fri, 18 Jun 2021 18:13:13 +0000
Message-ID: <127373.rc654606320@nixpkgs.nixlore.dev>
In-Reply-To: <127373.patch.4ba0878b3cb4@nixpkgs.nixlore.dev>
References: <127373@nixpkgs.nixlore.dev> <127373.patch.4ba0878b3cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127373#discussion_r654606320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvori/default.nix b/pkgs/development/libraries/libvori/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchurl, cmake } :
> +
> +stdenv.mkDerivation rec {
> +  pname = "libvori";
> +  version = "210412";
> +
> +  nativeBuildInputs = [ cmake ];
> +

```suggestion
```
