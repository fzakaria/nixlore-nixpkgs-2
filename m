From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Sun, 06 Mar 2022 15:54:04 +0000
Message-ID: <156578.c1059987747@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1059987747
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
88f988ae6226ffb5e3c9ae41a2d0cf9fd982109a is the first bad commit
commit 88f988ae6226ffb5e3c9ae41a2d0cf9fd982109a
Author: Pearu Peterson <pearu.peterson@gmail.com>
Date:   Fri Sep 3 21:56:18 2021 +0300

    Fix a bug in dependencies. Implement support for relational operations.

 numpy/f2py/crackfortran.py        |   7 +-
 numpy/f2py/symbolic.py            | 141 +++++++++++++++++++++++++++++++-------
 numpy/f2py/tests/test_symbolic.py |  38 +++++++++-
 3 files changed, 157 insertions(+), 29 deletions(-)
```
https://github.com/numpy/numpy/commit/88f988ae6226ffb5e3c9ae41a2d0cf9fd982109a

https://github.com/numpy/numpy/pull/19805
