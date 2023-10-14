From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-filter: 23.2 -> 23.3
Date: Sat, 14 Oct 2023 03:56:19 +0000
Message-ID: <257310.rc1359111511@nixpkgs.nixlore.dev>
In-Reply-To: <257310.patch.1a72a54975ca@nixpkgs.nixlore.dev>
References: <257310@nixpkgs.nixlore.dev> <257310.patch.1a72a54975ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257310#discussion_r1359111511
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -1,32 +1,32 @@
> [...]
>  , django
>  , djangorestframework, python, mock
>  }:
>  
>  buildPythonPackage rec {
>    pname = "django-filter";
> -  version = "23.2";
> +  version = "23.3";

format right below version, please.
