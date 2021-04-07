From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.24.1 -> 0.25.0
Date: Wed, 07 Apr 2021 14:02:31 +0000
Message-ID: <118729.rc608684253@nixpkgs.nixlore.dev>
In-Reply-To: <118729.patch.e7650150ad6d@nixpkgs.nixlore.dev>
References: <118729@nixpkgs.nixlore.dev> <118729.patch.e7650150ad6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118729#discussion_r608684253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tweedledum/default.nix b/pkgs/development/python-modules/tweedledum/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, cmake
> +, ninja
> +, scikit-build
> +  # Check Inputs
> +, pytestCheckHook

```suggestion
, scikit-build
, pytestCheckHook
```
