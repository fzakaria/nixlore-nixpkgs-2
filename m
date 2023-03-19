From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Sun, 19 Mar 2023 11:09:06 +0000
Message-ID: <221007.rc1141333773@nixpkgs.nixlore.dev>
In-Reply-To: <221007@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1141333773
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djhtml/default.nix b/pkgs/development/python-modules/djhtml/default.nix
> @@ -0,0 +1,21 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "djhtml";
> +  version = "3.0.5";

```suggestion
  version = "3.0.5";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
