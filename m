From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scrapy: 2.1.0 -> 2.2.0
Date: Mon, 06 Jul 2020 04:40:41 +0000
Message-ID: <92389.rc449980251@nixpkgs.nixlore.dev>
In-Reply-To: <92389.patch.8d1a3c78c437@nixpkgs.nixlore.dev>
References: <92389@nixpkgs.nixlore.dev> <92389.patch.8d1a3c78c437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92389#discussion_r449980251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -55,6 +56,7 @@ buildPythonPackage rec {
>      w3lib
>      zope_interface
>      protego
> +    itemadapter
>    ];
>  
>    patches = [

patch is failing for me:
```
builder for '/nix/store/7sirkvkrsixvncgb01xmpjh4sq863k6p-python3.7-Scrapy-2.2.0.drv' failed with exit code 1; last 10 log lines:
  Sourcing setuptools-check-hook
  unpacking sources
  unpacking source archive /nix/store/sf0l6s4q10c5jzr41v6i75wy7ky0wpm9-Scrapy-2.2.0.tar.gz
  source root is Scrapy-2.2.0
  setting SOURCE_DATE_EPOCH to timestamp 1592998808 of file Scrapy-2.2.0/setup.cfg
  patching sources
  applying patch /nix/store/pajwq6m88bh2mr4kir28qqj76vpidn37-permissions-fix.patch
  patching file scrapy/commands/startproject.py
  Hunk #2 FAILED at 76.
  1 out of 2 hunks FAILED -- saving rejects to file scrapy/commands/startproject.py.rej
```
