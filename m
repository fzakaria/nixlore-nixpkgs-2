From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRecompileBytecodeHook regressions
Date: Mon, 15 Jun 2020 17:04:11 +0000
Message-ID: <90516.c644256182@nixpkgs.nixlore.dev>
In-Reply-To: <90516@nixpkgs.nixlore.dev>
References: <90516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90516#issuecomment-644256182
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zope-testrunner
```
pythonRecompileBytecodePhase
*** Error compiling '/nix/store/ggczy6q0ind1wkllzviil5a5n5gb6kgj-python3.8-zope.testrunner-5.1/lib/python3.8/site-packages/zope/testrunner/tests/testrunner-ex/sample2/badsyntax.py'...
  File "/nix/store/ggczy6q0ind1wkllzviil5a5n5gb6kgj-python3.8-zope.testrunner-5.1/lib/python3.8/site-packages/zope/testrunner/tests/testrunner-ex/sample2/badsyntax.py", line 16
    importx unittest
            ^
SyntaxError: invalid syntax

builder for '/nix/store/mndgcl5f2mrfvgzzfvlkk94vi1q80cca-python3.8-zope.testrunner-5.1.drv' failed with exit code 1
```
Again its the tests that are installed.
