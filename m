From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i-pi: init at 2.4.0
Date: Tue, 01 Jun 2021 18:26:29 +0000
Message-ID: <125238.rc643383732@nixpkgs.nixlore.dev>
In-Reply-To: <125238.patch.c48f92cb146e@nixpkgs.nixlore.dev>
References: <125238@nixpkgs.nixlore.dev> <125238.patch.c48f92cb146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125238#discussion_r643383732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
> @@ -0,0 +1,41 @@
> +{ buildPythonPackage, lib, fetchFromGitHub, gfortran
> +, makeWrapper, numpy, pytest, mock, pytest-mock
> +} :
> +
> +buildPythonPackage rec {
> +  name = "i-PI";

```suggestion
  name = "i-pi";
```
