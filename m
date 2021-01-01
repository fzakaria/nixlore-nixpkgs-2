From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Fri, 01 Jan 2021 04:35:59 +0000
Message-ID: <107845.rc550729881@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r550729881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openbabel-bindings/default.nix b/pkgs/development/python-modules/openbabel-bindings/default.nix
> @@ -0,0 +1,24 @@
> +{stdenv, openbabel, python, buildPythonPackage}:

```suggestion
{ stdenv, openbabel, python, buildPythonPackage }:
```
