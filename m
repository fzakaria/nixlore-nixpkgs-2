From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.helper: 2.4.2 -> 2.5.0
Date: Sat, 06 Feb 2021 12:03:10 +0000
Message-ID: <112058.r584874791@nixpkgs.nixlore.dev>
In-Reply-To: <112058@nixpkgs.nixlore.dev>
References: <112058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112058#pullrequestreview-584874791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112058#issuecomment-774464261)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112058/results/python38Packages.helper/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import helper
>>> helper.version
'2.5.0'
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
