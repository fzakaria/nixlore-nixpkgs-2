From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pymongo: 4.1.1 -> 4.2.0
Date: Sat, 20 Aug 2022 11:12:54 +0000
Message-ID: <187584.rc950683781@nixpkgs.nixlore.dev>
In-Reply-To: <187584.patch.f8802c23a865@nixpkgs.nixlore.dev>
References: <187584@nixpkgs.nixlore.dev> <187584.patch.f8802c23a865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187584#discussion_r950683781
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
> @@ -6,12 +6,12 @@
>  
>  buildPythonPackage rec {
>    pname = "pymongo";
> -  version = "4.1.1";
> +  version = "4.2.0";
>    disabled = pythonOlder "3.6";

No releases [below 3.7](https://github.com/mongodb/mongo-python-driver/blob/4.2.0/setup.py#L319) are supported.

```suggestion
  disabled = pythonOlder "3.7";
```
