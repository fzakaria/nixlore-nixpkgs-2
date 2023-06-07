From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] takethetime: fetch from PyPI and disable checks
Date: Wed, 07 Jun 2023 09:29:42 +0000
Message-ID: <233694.rc1221259340@nixpkgs.nixlore.dev>
In-Reply-To: <233694.patch.6e4c540eeb44@nixpkgs.nixlore.dev>
References: <233694@nixpkgs.nixlore.dev> <233694.patch.6e4c540eeb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233694#discussion_r1221259340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/takethetime/default.nix b/pkgs/development/python-modules/takethetime/default.nix
> @@ -1,37 +1,26 @@
> [...]
>    };
>  
>    disabled = pythonOlder "3.6";
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> -
> -  pytestFlagsArray = [ "tests/tests.py" ];
> +  # Tests are timing dependent and aren't included with PyPI distribution

```suggestion
  # all tests are timing dependent
```
