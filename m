From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Thu, 06 Jul 2023 10:10:17 +0000
Message-ID: <240007.rc1254228435@nixpkgs.nixlore.dev>
In-Reply-To: <240007.patch.b7128ef55149@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.patch.b7128ef55149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1254228435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -60,16 +52,6 @@ buildPythonPackage rec {
> [...]
> -  # TODO: package eth-tester
> -  #nativeCheckInputs = [
> -  #  eth-tester
> -  #  eth-tester.optional-dependencies.py-evm
> -  #  py-geth
> -  #  pytestCheckHook
> -  #];
> -

```suggestion
  # TODO: package eth-tester required for tests
```
