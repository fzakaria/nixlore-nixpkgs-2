From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriv: init at 1.2.0
Date: Fri, 03 Feb 2023 10:20:18 +0000
Message-ID: <212603.rc1095636411@nixpkgs.nixlore.dev>
In-Reply-To: <212603.rc1095382112@nixpkgs.nixlore.dev>
References: <212603@nixpkgs.nixlore.dev> <212603.rc1095382112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212603#discussion_r1095636411
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/scriv/default.nix b/pkgs/applications/version-management/scriv/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, python3

I followed the nixpkgs section [`buildPythonApplication` function](https://nixos.org/manual/nixpkgs/unstable/#python) which states:

> When packaging a Python application with `buildPythonApplication`, it should be called with `callPackage` and passed `python` or `pythonPackages` (possibly specifying an interpreter version), like this:
>
> ``` nix
> { lib, python3 }:
> 
> python3.pkgs.buildPythonApplication rec {
>   ...
> ```

Should this be changed?
