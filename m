From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.portalocker: 1.7.0 -> 2.2.1
Date: Wed, 24 Mar 2021 08:37:39 +0000
Message-ID: <117444.rc600270910@nixpkgs.nixlore.dev>
In-Reply-To: <117444.patch.fd915be90d25@nixpkgs.nixlore.dev>
References: <117444@nixpkgs.nixlore.dev> <117444.patch.fd915be90d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117444#discussion_r600270910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/portalocker/default.nix b/pkgs/development/python-modules/portalocker/default.nix
> @@ -3,32 +3,29 @@
> [...]
> -    })
> +  propagatedBuildInputs = [
> +    redis
>    ];
>  
>    checkInputs = [
>      sphinx
>      pytest

```suggestion
    pytestCheckHook
```
