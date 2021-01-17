From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dotty-dict: init at 1.3.0
Date: Sun, 17 Jan 2021 23:26:42 +0000
Message-ID: <109670.rc559255380@nixpkgs.nixlore.dev>
In-Reply-To: <109670.patch.f7481bcb3e5f@nixpkgs.nixlore.dev>
References: <109670@nixpkgs.nixlore.dev> <109670.patch.f7481bcb3e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109670#discussion_r559255380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotty-dict/default.nix b/pkgs/development/python-modules/dotty-dict/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchPypi
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
