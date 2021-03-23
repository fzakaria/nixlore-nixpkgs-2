From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bitarray: 1.7.1 -> 1.8.0
Date: Tue, 23 Mar 2021 19:47:38 +0000
Message-ID: <117391.r619002952@nixpkgs.nixlore.dev>
In-Reply-To: <117391@nixpkgs.nixlore.dev>
References: <117391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117391#pullrequestreview-619002952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117391#issuecomment-805173546)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117391/results/python38Packages.bitarray/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import bitarray
>>> a = bitarray.bitarray([True, False, 0, 1])
>>> a
bitarray('1001')
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
