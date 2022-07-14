From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Thu, 14 Jul 2022 18:22:50 +0000
Message-ID: <177735.rc921451393@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.970fd4de3c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r921451393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
> @@ -0,0 +1,59 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonPackage
> +, sphinx
> +, setuptools_scm

```suggestion
, setuptools-scm
```
setuptools_scm is an alias https://github.com/NixOS/nixpkgs/blob/38b8d261dd599ab976772019e181a2d6097a6e06/pkgs/top-level/python-aliases.nix#L162
