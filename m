From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.filetype: 1.0.10 -> 1.0.13
Date: Sun, 01 May 2022 16:02:45 +0000
Message-ID: <171115.rc862492994@nixpkgs.nixlore.dev>
In-Reply-To: <171115.patch.7e315248b73d@nixpkgs.nixlore.dev>
References: <171115@nixpkgs.nixlore.dev> <171115.patch.7e315248b73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171115#discussion_r862492994
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filetype/default.nix b/pkgs/development/python-modules/filetype/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "filetype"
> +  ];
> +
> +  disabledTests = [
> +    # AttributeError: 'list' object has no attribute 'startswith'

```suggestion
    # https://github.com/h2non/filetype.py/issues/119
```
