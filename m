From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Thu, 06 Jul 2023 10:10:30 +0000
Message-ID: <240007.rc1254228755@nixpkgs.nixlore.dev>
In-Reply-To: <240007.rc1243728254@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.rc1243728254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1254228755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -60,16 +55,6 @@ buildPythonPackage rec {
> [...]
> -  #nativeCheckInputs = [
> -  #  eth-tester
> -  #  eth-tester.optional-dependencies.py-evm
> -  #  py-geth
> -  #  pytestCheckHook
> -  #];
> -
>    doCheck = false;

lets add the todo back and then we can keep this disabled.
