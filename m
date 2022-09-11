From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pycep-parser: 0.3.8 -> 0.3.9
Date: Sun, 11 Sep 2022 15:31:09 +0000
Message-ID: <190506.c1242988885@nixpkgs.nixlore.dev>
In-Reply-To: <190506@nixpkgs.nixlore.dev>
References: <190506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190506#issuecomment-1242988885
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency for checkov `cyclonedx-python-lib` fails. Doesn't seem to depend on this PR
```
======================================================================
ERROR: tests.test_output_xml (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_output_xml
Traceback (most recent call last):
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_output_xml.py", line 26, in <module>
    from data import (
ModuleNotFoundError: No module named 'data'
```
