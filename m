From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.dash*: bump
Date: Mon, 18 Oct 2021 13:59:02 +0000
Message-ID: <139778.rc730951244@nixpkgs.nixlore.dev>
In-Reply-To: <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
References: <139778@nixpkgs.nixlore.dev> <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139778#discussion_r730951244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -34,23 +35,22 @@ buildPythonPackage rec {
> [...]
> -  pythonImportsCheck = [
> -    "dash"
> +  pytestFlagsArray = [
> +    "tests/unit/test_{configs,fingerprint,resources}.py"
> +    "tests/unit/dash"
>    ];
>  
> +  pythonImportsCheck = ["dash"];

```suggestion
  pythonImportsCheck = [ "dash" ];
```
