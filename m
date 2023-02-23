From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.mixins: init at 0.1.4
Date: Thu, 23 Feb 2023 10:01:02 +0000
Message-ID: <217697.c1441481240@nixpkgs.nixlore.dev>
In-Reply-To: <217697@nixpkgs.nixlore.dev>
References: <217697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217697#issuecomment-1441481240
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that the `examples` directory only contains an empty file.

```bash
...ew/pr-217697]$ ls -lisa results/python311Packages.mixins/lib/python3.11/site-packages/examples/
total 12
27517848 4 dr-xr-xr-x 3 root root 4096 Jan  1  1970 .
27517842 4 dr-xr-xr-x 6 root root 4096 Jan  1  1970 ..
27501759 0 -r--r--r-- 1 root root    0 Jan  1  1970 __init__.py
27517853 4 dr-xr-xr-x 2 root root 4096 Jan  1  1970 __pycache__
```
