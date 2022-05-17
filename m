From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Tue, 17 May 2022 23:45:39 +0000
Message-ID: <108186.rc875356626@nixpkgs.nixlore.dev>
In-Reply-To: <108186.rc870778181@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.rc870778181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r875356626
X-GitHub-Login: PlushBeaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -0,0 +1,56 @@
> +{ buildPythonPackage, fetchFromGitHub, fetchpatch, lib, pythonOlder
> +, clang_7, python2

Upstream scripts invoked during the build of native modules are python2-only. I don't think that upstream developers are willing to upgrade them because CatBoost still supports Python 2 installation.
