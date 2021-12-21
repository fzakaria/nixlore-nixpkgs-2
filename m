From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.fonttools: avoid deprecation warnings from fontTools.misc.py23
Date: Tue, 21 Dec 2021 12:46:03 +0000
Message-ID: <151415.c998749982@nixpkgs.nixlore.dev>
In-Reply-To: <151415@nixpkgs.nixlore.dev>
References: <151415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151415#issuecomment-998749982
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ python3 -W default
Python 3.9.9 (main, Nov 15 2021, 18:05:17) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import fontTools.ttLib
/nix/store/7cgr32liqrn8yak95h1d6d4idfhwkabl-python3-3.9.9-env/lib/python3.9/site-packages/fontTools/misc/py23.py:11: DeprecationWarning: The py23 module has been deprecated and will be removed in a future release. Please update your code.
  warnings.warn(
```
That being said, the default warning filters hide DeprecationWarnings in many situations, so this might only affect Sage's testing harness.
