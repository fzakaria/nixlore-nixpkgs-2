From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:48:21 +0000
Message-ID: <177735.rc899960742@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.5dc2ac89039a@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.5dc2ac89039a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899960742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-timezone-field/default.nix b/pkgs/development/python-modules/django-timezone-field/default.nix
> @@ -13,15 +13,13 @@
>  
>  buildPythonPackage rec {
>    pname = "django-timezone-field";
> -  version = "4.2.3";
> +  version = "5.0";
>    format = "setuptools";

That is most likely wrong if we require poetry to build the package.
