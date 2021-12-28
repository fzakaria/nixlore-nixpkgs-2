From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Tue, 28 Dec 2021 12:58:17 +0000
Message-ID: <152069.rc775896174@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r775896174
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/setuptools.patch b/pkgs/development/python-modules/seafobj/setuptools.patch
> @@ -0,0 +1,24 @@
> [...]
> ++from setuptools import setup, find_packages
> ++
> ++__version__ = '6.2.10'
> ++
> ++
> ++setup(name='seafobj',
> ++      version=__version__,
> ++      license='BSD',

This should probably be ASL2, see [upstream license](https://github.com/haiwen/seafobj/blob/master/LICENSE.txt).
