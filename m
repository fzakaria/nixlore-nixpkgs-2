From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyICU: 2.3.1 -> 2.6
Date: Wed, 24 Mar 2021 23:29:19 +0000
Message-ID: <117508.rc600940584@nixpkgs.nixlore.dev>
In-Reply-To: <117508.patch.fb668e1df1b7@nixpkgs.nixlore.dev>
References: <117508@nixpkgs.nixlore.dev> <117508.patch.fb668e1df1b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117508#discussion_r600940584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicu/default.nix b/pkgs/development/python-modules/pyicu/default.nix
> @@ -1,33 +1,23 @@
> [...]
>    nativeBuildInputs = [ icu ]; # for icu-config
>    buildInputs = [ icu ];
> -  checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ six ];
> +  checkInputs = [ pytestCheckHook six ];
>  
>    meta = with lib; {
>      homepage = "https://pypi.python.org/pypi/PyICU/";

```suggestion
    homepage = "https://github.com/ovalhub/pyicu/";
```
