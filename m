From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adb-enhanced: init at 2.5.9
Date: Sat, 20 Feb 2021 23:22:56 +0000
Message-ID: <113839.rc579722610@nixpkgs.nixlore.dev>
In-Reply-To: <113839.rc579722473@nixpkgs.nixlore.dev>
References: <113839@nixpkgs.nixlore.dev> <113839.rc579722473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113839#discussion_r579722610
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, docopt, psutil, pythonOlder }:
> +
> +buildPythonPackage rec {
> +
> +  pname = "adb-enhanced";

Just saw and added it manually :)
