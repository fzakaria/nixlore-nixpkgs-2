From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.safe-pysha3: init at 1.0.3
Date: Sun, 29 Jan 2023 20:59:26 +0000
Message-ID: <213427.rc1090050509@nixpkgs.nixlore.dev>
In-Reply-To: <213427.rc1090048662@nixpkgs.nixlore.dev>
References: <213427@nixpkgs.nixlore.dev> <213427.rc1090048662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213427#discussion_r1090050509
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder }:

The tests are run by `setuptoolsCheckHook` implicitly.
