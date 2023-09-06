From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.django-jinja: 2.10.2 -> 2.11.0
Date: Wed, 06 Sep 2023 14:51:25 +0000
Message-ID: <253251.rc1317411602@nixpkgs.nixlore.dev>
In-Reply-To: <253251.rc1317410872@nixpkgs.nixlore.dev>
References: <253251@nixpkgs.nixlore.dev> <253251.rc1317410872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253251#discussion_r1317411602
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-jinja2/default.nix b/pkgs/development/python-modules/django-jinja2/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-jinja";
> -  version = "2.10.2";
> +  version = "2.11.0";
>  
>    disabled = pythonOlder "3.6";

https://github.com/niwinz/django-jinja/compare/2.10.2...2.11.0 LGTM otherwise.
