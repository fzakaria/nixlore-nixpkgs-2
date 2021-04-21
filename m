From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.woodblock: init at 0.1.7
Date: Wed, 21 Apr 2021 00:30:07 +0000
Message-ID: <120003.rc617121635@nixpkgs.nixlore.dev>
In-Reply-To: <120003.patch.f688feca4122@nixpkgs.nixlore.dev>
References: <120003@nixpkgs.nixlore.dev> <120003.patch.f688feca4122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120003#discussion_r617121635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woodblock/default.nix b/pkgs/development/python-modules/woodblock/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, click
> +, multimethod
> +, numpy
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
