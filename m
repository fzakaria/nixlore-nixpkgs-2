From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.solo-python: 0.0.27 -> 0.0.30
Date: Mon, 31 May 2021 10:25:44 +0000
Message-ID: <124949.r672177820@nixpkgs.nixlore.dev>
In-Reply-To: <124949@nixpkgs.nixlore.dev>
References: <124949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124949#pullrequestreview-672177820
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124949#issuecomment-851390188)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-124949/results/python38Packages.solo-python/lib/python3.8/site-packages]$ python
Python 3.8.9 (default, Apr  2 2021, 11:20:07) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import solo
>>> client = solo.client.find()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/r5vbx1kqjs1r7a952m7vf5hhw77z3yb6-python3.8-solo-python-0.0.30/lib/python3.8/site-packages/solo/client.py", line 39, in find
    raise solo.exceptions.NoSoloFoundError("no Solo found")
solo.exceptions.NoSoloFoundError: no Solo found
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
