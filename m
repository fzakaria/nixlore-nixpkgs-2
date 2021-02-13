From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.immutables: 0.14 -> 0.15
Date: Sat, 13 Feb 2021 17:15:41 +0000
Message-ID: <113010.r589981393@nixpkgs.nixlore.dev>
In-Reply-To: <113010@nixpkgs.nixlore.dev>
References: <113010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113010#pullrequestreview-589981393
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113010#issuecomment-778647426)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113010/results/python38Packages.immutables/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import immutables
>>> map = immutables.Map(a=1, b=2)
>>> print(map['a'])
1
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
