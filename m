From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bx-python: 0.8.10 -> 0.8.11
Date: Thu, 18 Mar 2021 16:59:58 +0000
Message-ID: <116583.r615651483@nixpkgs.nixlore.dev>
In-Reply-To: <116583@nixpkgs.nixlore.dev>
References: <116583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116583#pullrequestreview-615651483
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116583#issuecomment-802106504)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-116583/results/python38Packages.bx-python/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import bx_python
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'bx_python'
>>> import bx
>>> bx.__version__
'0.8.11'
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
