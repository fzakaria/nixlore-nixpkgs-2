From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] torf-cli: init at 3.4.0
Date: Fri, 07 May 2021 15:11:58 +0000
Message-ID: <121989.rc628292630@nixpkgs.nixlore.dev>
In-Reply-To: <121989.patch.6ed637dd6d75@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev> <121989.patch.6ed637dd6d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989#discussion_r628292630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torf/default.nix b/pkgs/development/python-modules/torf/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchFromGitHub, buildPythonPackage, pythonOlder, flatbencode
> +, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "torf";
> +  version = "3.1.3";

```suggestion
  version = "3.1.3";
  disabled = pythonOlder "3.6";
```
