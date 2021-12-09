From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Thu, 09 Dec 2021 18:11:32 +0000
Message-ID: <149729.c990099312@nixpkgs.nixlore.dev>
In-Reply-To: <149729@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#issuecomment-990099312
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to run the app with nixpkgs-review I get following error:
```
cobang 
Traceback (most recent call last):
  File "/nix/store/rs0932yak53a68yfkk4hdsskly5ap7h9-cobang-0.9.6/bin/..cobang-wrapped-wrapped", line 6, in <module>
    from cobang.__main__ import main
  File "/nix/store/rs0932yak53a68yfkk4hdsskly5ap7h9-cobang-0.9.6/lib/python3.9/site-packages/cobang/__main__.py", line 20, in <module>
    from .app import CoBangApplication
  File "/nix/store/rs0932yak53a68yfkk4hdsskly5ap7h9-cobang-0.9.6/lib/python3.9/site-packages/cobang/app.py", line 14, in <module>
    from PIL import Image
  File "/nix/store/ik33r2v6rzmglwni2dl4lq83ql7wjdlh-python3.8-Pillow-8.3.2/lib/python3.8/site-packages/PIL/Image.py", line 114, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/ik33r2v6rzmglwni2dl4lq83ql7wjdlh-python3.8-Pillow-8.3.2/lib/python3.8/site-packages/PIL/__init__.py)
```
Maybe there's a Python dependency missing?

On the other hand it works well when I compile and run it locally ...
