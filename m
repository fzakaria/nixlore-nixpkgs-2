From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.keyring: 21.5.0 -> 23.0.0
Date: Wed, 10 Mar 2021 19:12:25 +0000
Message-ID: <115778.rc591797798@nixpkgs.nixlore.dev>
In-Reply-To: <115778.patch.537be645d5e4@nixpkgs.nixlore.dev>
References: <115778@nixpkgs.nixlore.dev> <115778.patch.537be645d5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115778#discussion_r591797798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
> @@ -1,43 +1,47 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "207bd66f2a9881c835dad653da04e196c678bf104f8252141d2d3c4f31051579";
> +    sha256 = "237ff44888ba9b3918a7dcb55c8f1db909c95b6f071bfb46c6918f33f453a68a";
>    };
>  
>    nativeBuildInputs = [
>      setuptools_scm

```suggestion
    setuptools-scm
```
