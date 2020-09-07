From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-picklefield: Source from Github, fix test and build
Date: Mon, 07 Sep 2020 17:36:56 +0000
Message-ID: <97300.rc484531575@nixpkgs.nixlore.dev>
In-Reply-To: <97300.patch.b55db43c5493@nixpkgs.nixlore.dev>
References: <97300@nixpkgs.nixlore.dev> <97300.patch.b55db43c5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97300#discussion_r484531575
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
> @@ -1,16 +1,25 @@
> -{ lib, buildPythonPackage, fetchPypi, django }:
> +{ lib, buildPythonPackage, fetchFromGitHub, django }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, python, django }:
```
to fix eval
