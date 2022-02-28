From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioitertools: update to 0.10.0 and remove python 3.10 patch
Date: Mon, 28 Feb 2022 09:26:15 +0000
Message-ID: <162175.c1054055990@nixpkgs.nixlore.dev>
In-Reply-To: <162175@nixpkgs.nixlore.dev>
References: <162175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162175#issuecomment-1054055990
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162175` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- home-assistant-component-tests.aws
- python39Packages.aiobotocore
- python39Packages.aioitertools
- python39Packages.s3fs

  3 packages built:

- python310Packages.aiobotocore
- python310Packages.aioitertools
- python310Packages.s3fs
```bash
error: builder for '/nix/store/b98ppscc80karr9sincxsa5wn9cvbzc5-python3.9-aioitertools-0.10.0.drv' failed with exit code 1;
       last 10 log lines:
       >     File "/build/aioitertools-0.10.0/aioitertools/builtins.py", line 33, in <module>
       >       from .helpers import maybe_await, Orderable
       >     File "/build/aioitertools-0.10.0/aioitertools/helpers.py", line 10, in <module>
       >       from .types import P, R, T
       >     File "/build/aioitertools-0.10.0/aioitertools/types.py", line 18, in <module>
       >       from typing_extensions import ParamSpec
       >   ModuleNotFoundError: No module named 'typing_extensions'
```
