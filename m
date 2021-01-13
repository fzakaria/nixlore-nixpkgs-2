From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytmx: 3.22.0 -> 3.24.0
Date: Wed, 13 Jan 2021 09:35:31 +0000
Message-ID: <109259.rc556382775@nixpkgs.nixlore.dev>
In-Reply-To: <109259.patch.169b955b760c@nixpkgs.nixlore.dev>
References: <109259@nixpkgs.nixlore.dev> <109259.patch.169b955b760c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109259#discussion_r556382775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -1,21 +1,25 @@
> -{ lib, fetchFromGitHub, isPy3k, buildPythonPackage, pygame, pyglet, pysdl2, six }:
> +{ lib, fetchFromGitHub, isPy27, buildPythonPackage, pygame, pyglet, pysdl2, six }:

```suggestion
{ lib, fetchFromGitHub, isPy27, buildPythonPackage, pygame, pyglet, pysdl2, six, python }:
```
