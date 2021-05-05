From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.debugpy:_1.2.1_=E2=86=92_1.3.0?=
Date: Wed, 05 May 2021 06:52:39 +0000
Message-ID: <121751.r651974813@nixpkgs.nixlore.dev>
In-Reply-To: <121751@nixpkgs.nixlore.dev>
References: <121751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121751#pullrequestreview-651974813
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121751#issuecomment-832446408)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121751/results/python38Packages.debugpy/lib/python3.8/site-packages]$ python
Python 3.8.9 (default, Apr  2 2021, 11:20:07) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import debugpy
>>> debugpy.listen(("localhost", 5678))
('127.0.0.1', 5678)                                                                                                                                                            
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
