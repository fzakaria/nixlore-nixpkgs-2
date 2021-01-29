From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylink-square: init at 0.8.1
Date: Fri, 29 Jan 2021 16:18:22 +0000
Message-ID: <111158.rc566934470@nixpkgs.nixlore.dev>
In-Reply-To: <111158.patch.fbd5130605df@nixpkgs.nixlore.dev>
References: <111158@nixpkgs.nixlore.dev> <111158.patch.fbd5130605df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111158#discussion_r566934470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, buildPythonPackage, python3Packages, fetchPypi }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, psutil, six, future }:
```

see ["Python library packages in Nixpkgs"](https://nixos.org/manual/nixpkgs/unstable/#python)
