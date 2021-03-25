From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltons: 20.2.0 -> 20.2.1
Date: Thu, 25 Mar 2021 23:45:35 +0000
Message-ID: <117628.rc601908384@nixpkgs.nixlore.dev>
In-Reply-To: <117628.patch.69ecff63a687@nixpkgs.nixlore.dev>
References: <117628@nixpkgs.nixlore.dev> <117628.patch.69ecff63a687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117628#discussion_r601908384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
> @@ -1,19 +1,34 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, pytest }:
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchpatch
> +, pytestCheckHook }:

```suggestion
, pytestCheckHook
}:
```
