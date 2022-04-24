From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: switch to python3
Date: Sun, 24 Apr 2022 15:51:57 +0000
Message-ID: <169997.c1107867721@nixpkgs.nixlore.dev>
In-Reply-To: <169997@nixpkgs.nixlore.dev>
References: <169997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169997#issuecomment-1107867721
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that during the install phase we get
```
Traceback (most recent call last):
  File "/build/source/build/mapscript/python/setup.py", line 2, in <module>
    from setuptools import setup, find_packages, Distribution
ModuleNotFoundError: No module named 'setuptools'
```
If you provide it with `python3.pkgs.setuptools` it will be able to install the `mapscript` python module in the output.
