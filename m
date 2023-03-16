From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Thu, 16 Mar 2023 12:29:43 +0000
Message-ID: <218587.rc1138579386@nixpkgs.nixlore.dev>
In-Reply-To: <218587.patch.b6629ca28623@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.patch.b6629ca28623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1138579386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
> @@ -0,0 +1,66 @@
> +{ anyascii
> +, beautifulsoup4
> +, buildPythonPackage
> +, callPackage
> +, django
> +, django-filter
> +, django_modelcluster

```suggestion
, django-modelcluster
```
