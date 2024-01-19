From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.asgiref: 3.5.2 -> 3.6.0; python310Packages.django: 4.1.7 -> 4.7.0 and enable tests
Date: Fri, 19 Jan 2024 05:47:06 +0000
Message-ID: <224557.rc1458380279@nixpkgs.nixlore.dev>
In-Reply-To: <224557.patch.7109d10aab33@nixpkgs.nixlore.dev>
References: <224557@nixpkgs.nixlore.dev> <224557.patch.7109d10aab33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224557#discussion_r1458380279
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
> @@ -43,14 +43,14 @@
> [...]
>  buildPythonPackage rec {
>    pname = "Django";
> -  version = "4.1.7";
> +  version = "4.2";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.10";

https://docs.djangoproject.com/en/4.2/releases/4.2/
```
Django 4.2 supports Python 3.8, 3.9, 3.10, 3.11, and 3.12 (as of 4.2.8). 
```
Why disable <= 3.10...?
