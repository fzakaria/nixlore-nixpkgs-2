From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.magicgui: 0.3.7 -> 0.5.1
Date: Mon, 18 Jul 2022 15:37:11 +0000
Message-ID: <178723.c1187653627@nixpkgs.nixlore.dev>
In-Reply-To: <178723@nixpkgs.nixlore.dev>
References: <178723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178723#issuecomment-1187653627
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❯ ./results/napari/bin/napari
> ...
>   File "/nix/store/h7vdsx59ilyfkjxipzysqv3vm2wx8a64-python3.9-pytomlpp-1.0.6/lib/python3.9/site-packages/pytomlpp/__init__.py", line 5, in <module>
>     from ._impl import DecodeError
> ModuleNotFoundError: No module named 'pytomlpp._imp
> ```
>
> Arghh =\

I've rebased this on current master and the error is no longer present. Please merge
