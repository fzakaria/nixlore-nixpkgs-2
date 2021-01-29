From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.npyscreen: init at 4.10.5
Date: Fri, 29 Jan 2021 20:48:04 +0000
Message-ID: <111157.rc567085247@nixpkgs.nixlore.dev>
In-Reply-To: <111157.patch.5a6f18aa8e00@nixpkgs.nixlore.dev>
References: <111157@nixpkgs.nixlore.dev> <111157.patch.5a6f18aa8e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111157#discussion_r567085247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/npyscreen/default.nix b/pkgs/development/python-modules/npyscreen/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, stdenv, buildPythonPackage, fetchPypi }:

```suggestion
{ lib, buildPythonPackage, fetchPypi }:
```

stdenv is not used.
