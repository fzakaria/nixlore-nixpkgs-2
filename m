From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.ckcc-protocol: 1.0.2 -> 1.0.3
Date: Thu, 25 Feb 2021 07:24:48 +0000
Message-ID: <114310.r598260588@nixpkgs.nixlore.dev>
In-Reply-To: <114310@nixpkgs.nixlore.dev>
References: <114310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114310#pullrequestreview-598260588
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114310#issuecomment-785671853)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114310/results/python38Packages.ckcc-protocol/lib/python3.8/site-packages]$ python
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ckcc
>>> print(ckcc.__version__)
1.0.3
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
