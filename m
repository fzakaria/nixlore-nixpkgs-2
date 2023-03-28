From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.typeguard:_move_setuptools-sc?= =?utf-8?q?m_to_correct_input,_ad=E2=80=A6?=
Date: Tue, 28 Mar 2023 09:38:04 +0000
Message-ID: <223297.rc1150311928@nixpkgs.nixlore.dev>
In-Reply-To: <223297.patch.bb9e65549fe4@nixpkgs.nixlore.dev>
References: <223297@nixpkgs.nixlore.dev> <223297.patch.bb9e65549fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223297#discussion_r1150311928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
> @@ -47,11 +48,10 @@ buildPythonPackage rec {
> [...]
>  
> -  disabled = pythonOlder "3.3";
> -
>    meta = with lib; {
>      description = "This library provides run-time type checking for functions defined with argument type annotations";
>      homepage = "https://github.com/agronholm/typeguard";
>      license = licenses.mit;
> +    maintainer = with maintainer; [ ];

```suggestion
    maintainers = with maintainers; [ ];
```
