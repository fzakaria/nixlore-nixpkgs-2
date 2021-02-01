From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysaml2: 5.0.0 -> 6.5.1, addressing CVE-2021-21238 & CVE-2021-21239
Date: Mon, 01 Feb 2021 00:08:10 +0000
Message-ID: <111511.rc567507229@nixpkgs.nixlore.dev>
In-Reply-To: <111511.patch.03058d38bb46@nixpkgs.nixlore.dev>
References: <111511@nixpkgs.nixlore.dev> <111511.patch.03058d38bb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111511#discussion_r567507229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -1,17 +1,18 @@
> [...]
>  , buildPythonPackage
>  , isPy3k
> +, pythonOlder
>  , fetchFromGitHub
>  , fetchpatch
>  , substituteAll
>  , xmlsec
>  , cryptography, defusedxml, future, pyopenssl, dateutil, pytz, requests, six

```suggestion
, cryptography, defusedxml, pyopenssl, dateutil, pytz, requests, six
```
