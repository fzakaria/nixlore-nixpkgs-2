From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.pathlib2: fix build
Date: Mon, 28 Mar 2022 17:24:17 +0000
Message-ID: <166097.rc836671586@nixpkgs.nixlore.dev>
In-Reply-To: <166097.patch.6319376cb644@nixpkgs.nixlore.dev>
References: <166097@nixpkgs.nixlore.dev> <166097.patch.6319376cb644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166097#discussion_r836671586
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
> @@ -17,16 +18,19 @@ buildPythonPackage rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "This module offers classes representing filesystem paths with semantics appropriate for different operating systems.";
> -    homepage = "https://pypi.python.org/pypi/pathlib2/";
> -    license = with lib.licenses; [ mit ];
> +    homepage = "https://pypi.org/project/pathlib2/";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ SuperSandor2000 ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 ];
```
