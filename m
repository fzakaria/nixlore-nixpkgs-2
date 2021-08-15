From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update python3Packages.dash* packages
Date: Sun, 15 Aug 2021 01:14:37 +0000
Message-ID: <133866.c898979375@nixpkgs.nixlore.dev>
In-Reply-To: <133866@nixpkgs.nixlore.dev>
References: <133866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133866#issuecomment-898979375
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add least add pythonImportsChecks.
```
       last 10 log lines:
       >     import dash as _dash
       > ModuleNotFoundError: No module named 'dash'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 2 tests in 0.000s
       >
       > FAILED (errors=2)
       > Test failed: <unittest.runner.TextTestResult run=2 errors=2 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=2 errors=2 failures=0>
```
they depend on dash so there's recursion
