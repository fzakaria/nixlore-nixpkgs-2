From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyHS100: init at 0.3.5.1
Date: Sun, 02 Aug 2020 02:32:39 +0000
Message-ID: <94483.rc464022332@nixpkgs.nixlore.dev>
In-Reply-To: <94483.rc464019697@nixpkgs.nixlore.dev>
References: <94483@nixpkgs.nixlore.dev> <94483.rc464019697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94483#discussion_r464022332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-datetime/default.nix b/pkgs/development/python-modules/click-datetime/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, click }:
> +
> +buildPythonPackage rec {
> +  pname = "click-datetime";
> +  version = "0.2";

pip treats 0.2.0 and 0.2 as the same version. Additionally, pip version check will look at the version written as part package installation.
