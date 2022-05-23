From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.djangorestframework:_3.12.4_-?= =?utf-8?q?>_3.13.1,_enable_tests=E2=80=A6?=
Date: Mon, 23 May 2022 19:41:36 +0000
Message-ID: <173586.rc879809573@nixpkgs.nixlore.dev>
In-Reply-To: <173586.patch.efe825af166c@nixpkgs.nixlore.dev>
References: <173586@nixpkgs.nixlore.dev> <173586.patch.efe825af166c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173586#discussion_r879809573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
> @@ -1,26 +1,52 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, django, pytz, isPy27 }:
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, coreapi
> +, django
> +, django-guardian

> error: Function called without required argument "django-guardian" at /home/hexa/git/nixos/master/pkgs/development/python-modules/djangorestframework/default.nix:6, did you mean "django_guardian"?

Missing the rename.
