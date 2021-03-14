From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bitarray: 1.7.0 -> 1.7.1
Date: Sun, 14 Mar 2021 23:18:14 +0000
Message-ID: <116356.r611750529@nixpkgs.nixlore.dev>
In-Reply-To: <116356@nixpkgs.nixlore.dev>
References: <116356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116356#pullrequestreview-611750529
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116356#issuecomment-798998405)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116356/results/python38Packages.bitarray/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from bitarray import bitarray
>>> a = bitarray([True, True, False, False])
>>> a
bitarray('1100')
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
