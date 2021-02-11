From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mergedeep: 1.3.1 -> 1.3.4
Date: Thu, 11 Feb 2021 11:15:59 +0000
Message-ID: <112736.r588452748@nixpkgs.nixlore.dev>
In-Reply-To: <112736@nixpkgs.nixlore.dev>
References: <112736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112736#pullrequestreview-588452748
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112736#issuecomment-777372879)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112736/results/python38Packages.mergedeep/lib/python3.8/site-packages]$ python
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from mergedeep import merge
>>> a = {"keyA": 1}
>>> b = {"keyB": {"sub1": 10}}
>>> c = {"keyB": {"sub2": 20}}
>>> merged = merge({}, a, b, c) 
>>> print(merged)
{'keyA': 1, 'keyB': {'sub1': 10, 'sub2': 20}}
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
