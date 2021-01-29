From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keystone-engine: init at 0.9.2
Date: Fri, 29 Jan 2021 16:45:57 +0000
Message-ID: <111160.rc566952778@nixpkgs.nixlore.dev>
In-Reply-To: <111160.patch.6e1880584770@nixpkgs.nixlore.dev>
References: <111160@nixpkgs.nixlore.dev> <111160.patch.6e1880584770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111160#discussion_r566952778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystone-engine/default.nix b/pkgs/development/python-modules/keystone-engine/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, buildPythonPackage, fetchPypi, keystone }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, keystone }:
```
