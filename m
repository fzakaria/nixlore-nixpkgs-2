From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.scipy: use pytestCheckHook && python3.pkgs.numpy: small cleanup
Date: Thu, 21 Sep 2023 12:23:23 +0000
Message-ID: <255607.rc1332967372@nixpkgs.nixlore.dev>
In-Reply-To: <255607.patch.7d77a5c129c7@nixpkgs.nixlore.dev>
References: <255607@nixpkgs.nixlore.dev> <255607.patch.7d77a5c129c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255607#discussion_r1332967372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -102,10 +103,14 @@ in buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    # Parallelises tests a bit

```suggestion
```
