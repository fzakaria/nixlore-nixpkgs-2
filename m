From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.python-keycloak: 0.27.0 -> 2.6.0
Date: Wed, 26 Oct 2022 12:22:46 +0000
Message-ID: <197892.rc1005607053@nixpkgs.nixlore.dev>
In-Reply-To: <197892.patch.828e14c52d84@nixpkgs.nixlore.dev>
References: <197892@nixpkgs.nixlore.dev> <197892.patch.828e14c52d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197892#discussion_r1005607053
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
> @@ -3,29 +3,36 @@
> [...]
>      requests
>      python-jose
>    ];
>  
>    checkInputs = [
> -    unittestCheckHook
>      httmock
> +    pytest

At first glance it looks like that we could use `pytestCheckHook`.

```suggestion
    pytestCheckHook
```
