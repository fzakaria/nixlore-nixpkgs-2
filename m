From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Wed, 10 Mar 2021 10:30:36 +0000
Message-ID: <115729.rc591330433@nixpkgs.nixlore.dev>
In-Reply-To: <115729.patch.e8e34953af86@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev> <115729.patch.e8e34953af86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#discussion_r591330433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/percol/default.nix b/pkgs/development/python-modules/percol/default.nix
> @@ -1,25 +1,24 @@
> -{ lib, buildPythonPackage, fetchPypi, isPy3k
> -, six
> +{ lib, buildPythonPackage, fetchFromGitHub,
> +  cmigemo
>  }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, cmigemo }:
```
