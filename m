From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pycaption: 1.0.1 -> 2.1.0
Date: Sun, 15 Jan 2023 09:25:26 +0000
Message-ID: <210768.c1383100546@nixpkgs.nixlore.dev>
In-Reply-To: <210768@nixpkgs.nixlore.dev>
References: <210768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210768#issuecomment-1383100546
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210768` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.pycaption

  2 packages built:

- gnomecast
- python310Packages.pycaption
```bash
error: builder for '/nix/store/wkh6ilych88fphwh1brx8fgwnrmaarcn-python3.11-inflect-6.0.2.drv' failed with exit code 134;
       last 10 log lines:
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > no Makefile or custom installCheckPhase, doing nothing
       > pythonCatchConflictsPhase
       > pythonRemoveBinBytecodePhase
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: inflect
       > python3.11: /nix/store/hi1kv51l7rba36vqr3gf6wcpg57aiy3y-python3-3.11.1/include/python3.11/cpython/methodobject.h:59: PyCFunction_GET_FLAGS: Assertion `PyCFunction_Check(func)' failed.
       > /nix/store/xxyl5qms2wpk4407gh358n73gz7d5wk5-python-imports-check-hook.sh/nix-support/setup-hook: line 10:   138 Aborted                 (core dumped) /nix/store/hi1kv51l7rba36vqr3gf6wcpg57aiy3y-python3-3.11.1/bin/python3.11 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
````
