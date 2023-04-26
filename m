From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.40.0 -> 2.40.1
Date: Wed, 26 Apr 2023 11:33:02 +0000
Message-ID: <228228.c1523264763@nixpkgs.nixlore.dev>
In-Reply-To: <228228@nixpkgs.nixlore.dev>
References: <228228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228228#issuecomment-1523264763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failure is in some python dependency 

```
tests/integration/test_main.py::test_schema_v30 OK
PASSED
tests/integration/test_main.py::test_schema_v2 OK
PASSED
tests/integration/test_main.py::test_errors_on_missing_description_best PASSED
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
tests/integration/test_main.py::test_errors_on_missing_description_full PASSED
tests/integration/test_main.py::test_schema_unknown usage: __main__.py
       [-h]
       [--errors {best-match,all}]
       [--schema {2.0,3.0.0,3.1.0,detect}]
       filename
__main__.py: error: argument --schema: invalid choice: 'x.x' (choose from '2.0', '3.0.0', '3.1.0', 'detect')
PASSED
tests/integration/test_main.py::test_unknown_error 
PASSED
tests/integration/test_main.py::test_nonexisting_file No such file: i_dont_exist.yaml
PASSED
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
tests/integration/test_main.py::test_schema_stdin OK
PASSED
```
