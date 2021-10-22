From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.param: 1.11.1 -> 1.12.0, python3Packages.intake: 0.6.3 -> 0.6.4
Date: Fri, 22 Oct 2021 10:52:39 +0000
Message-ID: <142547.rc734436951@nixpkgs.nixlore.dev>
In-Reply-To: <142547.patch.5c46d745d5a5@nixpkgs.nixlore.dev>
References: <142547@nixpkgs.nixlore.dev> <142547.patch.5c46d745d5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142547#discussion_r734436951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
> @@ -1,67 +1,72 @@
> [...]
> -    pyarrow
>      pytestCheckHook
>    ];
>  
>    postPatch = ''
> -    # Is in setup_requires but not used in setup.py...
> -    substituteInPlace setup.py --replace "'pytest-runner'" ""
> +    # Is in setup_requires but not used in setup.py

```suggestion
```
