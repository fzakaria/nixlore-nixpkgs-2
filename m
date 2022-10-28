From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-subtests: patch failing tests
Date: Fri, 28 Oct 2022 20:01:32 +0000
Message-ID: <198292.rc1008413410@nixpkgs.nixlore.dev>
In-Reply-To: <198292.patch.9f11933b1eb6@nixpkgs.nixlore.dev>
References: <198292@nixpkgs.nixlore.dev> <198292.patch.9f11933b1eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198292#discussion_r1008413410
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-subtests/default.nix b/pkgs/development/python-modules/pytest-subtests/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-subtests";
> -  version = "0.8.0";
> +  version = "0.9.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

Only Python [> 3.7](https://github.com/pytest-dev/pytest-subtests/blob/main/setup.py#L23) is supported.

```suggestion
  disabled = pythonOlder "3.7";
```
