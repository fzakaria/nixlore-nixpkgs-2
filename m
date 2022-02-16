From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Wed, 16 Feb 2022 21:49:58 +0000
Message-ID: <160067.c1042343296@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#issuecomment-1042343296
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15 `numpy` also fails to build:

```
...
...
  File "/private/tmp/nix-build-python3.9-numpy-1.21.5.drv-0/numpy-1.21.5/numpy/distutils/unixccompiler.py", line 52, in UnixCCompiler__compile
    display = '%s: %s' % (os.path.basename(self.compiler_so_cxx[0]), src)
AttributeError: 'UnixCCompiler' object has no attribute 'compiler_so_cxx'
```
