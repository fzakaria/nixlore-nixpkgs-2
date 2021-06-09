From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyathena: init at 2.3.0
Date: Wed, 09 Jun 2021 10:59:10 +0000
Message-ID: <126085.rc648193277@nixpkgs.nixlore.dev>
In-Reply-To: <126085.patch.7c02bd1fae16@nixpkgs.nixlore.dev>
References: <126085@nixpkgs.nixlore.dev> <126085.patch.7c02bd1fae16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126085#discussion_r648193277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  pname = "PyAthena";
> +  version = "2.3.0";
> +in buildPythonPackage {
> +  inherit pname version;
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "PyAthena";
    inherit version;
```
