From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-git-helper: 1.1.0 -> 1.1.1
Date: Tue, 05 Jan 2021 21:00:39 +0000
Message-ID: <108513.c754896304@nixpkgs.nixlore.dev>
In-Reply-To: <108513@nixpkgs.nixlore.dev>
References: <108513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108513#issuecomment-754896304
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error when building. do you know off-hand if that's a new dependency on your side?
```
======================================================================
ERROR: test_passgithelper (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_passgithelper
Traceback (most recent call last):
  File "/nix/store/papbnjfxwrdkmz6xfp7v2q7nxyvgcr5l-python3-3.8.6/lib/python3.8/unittest/loader.py", lin>
    module = self._get_module_from_name(name)
  File "/nix/store/papbnjfxwrdkmz6xfp7v2q7nxyvgcr5l-python3-3.8.6/lib/python3.8/unittest/loader.py", lin>
    __import__(name)
  File "/build/source/test_passgithelper.py", line 7, in <module>
    from pytest_mock import MockFixture
ModuleNotFoundError: No module named 'pytest_mock'


----------------------------------------------------------------------
Ran 1 test in 0.000s
