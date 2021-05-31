From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avell-unofficial-control-center: init at 1.0.4
Date: Mon, 31 May 2021 09:41:55 +0000
Message-ID: <124234.rc642360117@nixpkgs.nixlore.dev>
In-Reply-To: <124234.patch.d5d679948567@nixpkgs.nixlore.dev>
References: <124234@nixpkgs.nixlore.dev> <124234.patch.d5d679948567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124234#discussion_r642360117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elevate/default.nix b/pkgs/development/python-modules/elevate/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchPypi, buildPythonPackage, fetchpatch, setuptools_scm }:

```suggestion
{ lib, fetchPypi, buildPythonPackage, fetchpatch, setuptools-scm }:
```
