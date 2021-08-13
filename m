From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.babelfish: 0.5.5 -> 0.6.0
Date: Fri, 13 Aug 2021 21:56:06 +0000
Message-ID: <133777.c898739423@nixpkgs.nixlore.dev>
In-Reply-To: <133777@nixpkgs.nixlore.dev>
References: <133777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133777#issuecomment-898739423
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only new failure on macos 10.15 & nixos x86_64:
```
builder for '/nix/store/s5rjyc7kqk4bx60dkf4qixiyiy253i1n-mnamer-2.5.3.drv' failed with exit code 4; last 10 log lines:
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  pytestCheckPhase
  Executing pytestCheckPhase
  ImportError while loading conftest '/build/source/tests/conftest.py'.
  tests/__init__.py:4: in <module>
      from mnamer.const import SUBTITLE_CONTAINERS
  mnamer/const.py:9: in <module>
      from babelfish import __version__ as babelfish_version
  E   ImportError: cannot import name '__version__' from 'babelfish' (/nix/store/2y6wxxzygndwm2riyhf6v4rcdbgja91s-python3.9-babelfish-0.6.0/lib/python3.9/site-packages/babelfish/__init__.py)
```
