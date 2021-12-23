From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.colcon-common-extensions: init at 0.2.1
Date: Thu, 23 Dec 2021 09:12:20 +0000
Message-ID: <149113.rc774426771@nixpkgs.nixlore.dev>
In-Reply-To: <149113.patch.f2a5fcfa25db@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev> <149113.patch.f2a5fcfa25db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113#discussion_r774426771
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchgit, buildPythonPackage, colcon-core, colcon-library-path, colcon-test-result, pytest }:

```suggestion
{ lib, fetchFromGitHub, buildPythonPackage, colcon-core, colcon-library-path, colcon-test-result, pytest }:
```
