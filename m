From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-sampledatahelper: fix build
Date: Sat, 06 Feb 2021 13:54:11 +0000
Message-ID: <112135.rc571438243@nixpkgs.nixlore.dev>
In-Reply-To: <112135.patch.b8a5af63751d@nixpkgs.nixlore.dev>
References: <112135@nixpkgs.nixlore.dev> <112135.patch.b8a5af63751d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112135#discussion_r571438243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sampledatahelper/default.nix b/pkgs/development/python-modules/django-sampledatahelper/default.nix
> @@ -12,19 +19,21 @@ buildPythonPackage rec {
>      license = lib.licenses.bsd3;

Meta should be at the end.
