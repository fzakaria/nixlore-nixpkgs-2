From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nc_dnsapi: init at 0.1.5
Date: Wed, 19 Oct 2022 13:49:04 +0000
Message-ID: <195925.rc999481465@nixpkgs.nixlore.dev>
In-Reply-To: <195925.r1147614551@nixpkgs.nixlore.dev>
References: <195925@nixpkgs.nixlore.dev> <195925.r1147614551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195925#discussion_r999481465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nc_dnsapi/default.nix b/pkgs/development/python-modules/nc_dnsapi/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nc_dnsapi";

```suggestion
  pname = "nc-dnsapi";
```
