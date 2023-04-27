From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Thu, 27 Apr 2023 18:12:03 +0000
Message-ID: <227420.rc1179528739@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.608908ed7a44@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.608908ed7a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1179528739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lit/default.nix b/pkgs/development/python-modules/lit/default.nix
> @@ -1,10 +1,14 @@
> -{ lib, python3 }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, python3

```suggestion
, python
```
this is important
