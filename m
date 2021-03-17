From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.deprecated: 1.2.11 -> 1.2.12
Date: Wed, 17 Mar 2021 08:49:44 +0000
Message-ID: <116359.r614048784@nixpkgs.nixlore.dev>
In-Reply-To: <116359@nixpkgs.nixlore.dev>
References: <116359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116359#pullrequestreview-614048784
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116359#issuecomment-800906465)
- [x] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-116359/results/python38Packages.deprecated/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from deprecated import deprecated
>>> @deprecated
... def some_old_function(x, y):
...     return x + y
... 
>>> some_old_function(4, 5)
<stdin>:1: DeprecationWarning: Call to deprecated function (or staticmethod) some_old_function.
9
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
