From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyte: 0.8.0 -> 0.8.1
Date: Fri, 29 Jul 2022 13:32:50 +0000
Message-ID: <183379.rc933271228@nixpkgs.nixlore.dev>
In-Reply-To: <183379.patch.ffe37ca4f7f4@nixpkgs.nixlore.dev>
References: <183379@nixpkgs.nixlore.dev> <183379.patch.ffe37ca4f7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183379#discussion_r933271228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyte/default.nix b/pkgs/development/python-modules/pyte/default.nix
> @@ -1,12 +1,19 @@
> -{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, pytest-runner, wcwidth }:
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pytestCheckHook
> +, pytest-runner
> +, wcwidth }:

```suggestion
, wcwidth
}:
```
