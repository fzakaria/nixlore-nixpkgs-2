From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-pidfile: init at 3.0.0
Date: Mon, 05 Jul 2021 16:53:38 +0000
Message-ID: <129272.rc664051380@nixpkgs.nixlore.dev>
In-Reply-To: <129272.patch.b424bbec4117@nixpkgs.nixlore.dev>
References: <129272@nixpkgs.nixlore.dev> <129272.patch.b424bbec4117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129272#discussion_r664051380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pidfile/default.nix b/pkgs/development/python-modules/python-pidfile/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  psutil,
> +}:

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, psutil
}:
```
