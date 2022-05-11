From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.praw: 7.5.0 -> 7.6.0
Date: Wed, 11 May 2022 08:32:09 +0000
Message-ID: <172464.rc870021691@nixpkgs.nixlore.dev>
In-Reply-To: <172464.patch.0ecfb204ae24@nixpkgs.nixlore.dev>
References: <172464@nixpkgs.nixlore.dev> <172464.patch.0ecfb204ae24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172464#discussion_r870021691
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "praw";
> -  version = "7.5.0";
> +  version = "7.6.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

The release notes say:

```
Drop support for Python 3.6, which is end-of-life on 2021-12-23.
```

Does this mean this should now be `pythonOlder "3.7"`?
