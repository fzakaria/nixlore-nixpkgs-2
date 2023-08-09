From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.django-debug-toolbar: 3.8.1 -> 4.1
Date: Wed, 09 Aug 2023 07:21:06 +0000
Message-ID: <248088.rc1288056929@nixpkgs.nixlore.dev>
In-Reply-To: <248088.patch.34fe16d3a28b@nixpkgs.nixlore.dev>
References: <248088@nixpkgs.nixlore.dev> <248088.patch.34fe16d3a28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248088#discussion_r1288056929
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-debug-toolbar";
> -  version = "3.8.1";
> +  version = "4.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
