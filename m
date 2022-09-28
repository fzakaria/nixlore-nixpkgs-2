From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysolfc: 2.6.4 -> 2.16.0
Date: Wed, 28 Sep 2022 09:19:51 +0000
Message-ID: <193284.rc982161327@nixpkgs.nixlore.dev>
In-Reply-To: <193284.r1123326906@nixpkgs.nixlore.dev>
References: <193284@nixpkgs.nixlore.dev> <193284.r1123326906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193284#discussion_r982161327
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi, python3Packages }:
> +
> +buildPythonPackage rec {
> +  pname = "pysol_cards";

```suggestion
  pname = "pysol-cards";
```
