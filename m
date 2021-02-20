From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adb-enhanced: init at 2.5.9
Date: Sat, 20 Feb 2021 23:20:43 +0000
Message-ID: <113839.rc579722473@nixpkgs.nixlore.dev>
In-Reply-To: <113839.patch.5590b2bacd48@nixpkgs.nixlore.dev>
References: <113839@nixpkgs.nixlore.dev> <113839.patch.5590b2bacd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113839#discussion_r579722473
X-GitHub-Login: SuperSandro2000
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

```suggestion
buildPythonPackage rec {
  pname = "adb-enhanced";
```

@fabaff because GitHub and whitespace 🤷🏼
