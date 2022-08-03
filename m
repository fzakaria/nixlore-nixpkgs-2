From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 03 Aug 2022 21:32:35 +0000
Message-ID: <183099.rc937156363@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.45206b2012c4@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.45206b2012c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937156363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusbsio/default.nix b/pkgs/development/python-modules/libusbsio/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildPythonPackage, libusbsio }:
> +
> +buildPythonPackage rec {
> +  pname = "libusbsio";
> +  version = libusbsio.version;

```suggestion
  inherit (libusbsio) version;
```
