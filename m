From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.woob: init at 3.0
Date: Tue, 13 Apr 2021 00:09:29 +0000
Message-ID: <119215.rc612031150@nixpkgs.nixlore.dev>
In-Reply-To: <119215.patch.2e2b67bc528d@nixpkgs.nixlore.dev>
References: <119215@nixpkgs.nixlore.dev> <119215.patch.2e2b67bc528d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119215#discussion_r612031150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
> @@ -0,0 +1,79 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy27

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, isPy27
```
