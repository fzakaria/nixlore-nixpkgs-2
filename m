From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bitarray: 1.8.0 -> 1.8.1
Date: Sat, 27 Mar 2021 08:53:39 +0000
Message-ID: <117744.r622633208@nixpkgs.nixlore.dev>
In-Reply-To: <117744@nixpkgs.nixlore.dev>
References: <117744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117744#pullrequestreview-622633208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117744#issuecomment-808694108)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117744/results/python38Packages.bitarray/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from bitarray import bitarray
>>> array = bitarray([False, True, True, 0, 1])
>>> array
bitarray('01101')
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
