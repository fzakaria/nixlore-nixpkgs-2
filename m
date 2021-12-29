From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Wed, 29 Dec 2021 02:12:22 +0000
Message-ID: <152069.rc776127099@nixpkgs.nixlore.dev>
In-Reply-To: <152069.rc775896174@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.rc775896174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r776127099
X-GitHub-Login: Pacman99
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

I don't love this method to add the setup.py, because it means I'd have to maintain the patch too. Is there a better way to package a python library without a setup.py?
