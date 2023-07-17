From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update slither-analyzier & crytic-compiler & echidna
Date: Mon, 17 Jul 2023 20:27:05 +0000
Message-ID: <230067.rc1265863459@nixpkgs.nixlore.dev>
In-Reply-To: <230067.patch.d20ff6f76423@nixpkgs.nixlore.dev>
References: <230067@nixpkgs.nixlore.dev> <230067.patch.d20ff6f76423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230067#discussion_r1265863459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -18,27 +19,31 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with lib; {
>      description = "Abstraction layer for smart contract build systems";
>      homepage = "https://github.com/crytic/crytic-compile";
>      changelog = "https://github.com/crytic/crytic-compile/releases/tag/${version}";
>      license = licenses.agpl3Plus;
> -    maintainers = with maintainers; [ SuperSandro2000 arturcygan ];
> +    maintainers = with maintainers; [ SuperSandro2000 arturcygan hellwolf ];

```suggestion
    maintainers = with maintainers; [ arturcygan hellwolf ];
```
