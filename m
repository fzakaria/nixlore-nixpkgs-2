From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] python3Packages.virtualenv: 20.2.1 -> 20.3.1
Date: Tue, 19 Jan 2021 19:47:35 +0000
Message-ID: <109930.c763086271@nixpkgs.nixlore.dev>
In-Reply-To: <109930@nixpkgs.nixlore.dev>
References: <109930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109930#issuecomment-763086271
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm too slow...in #109994 I got the error:

```bash
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/3han1yi5k9xlnpggxmikdfksn6bjncdw-python3.7-virtualenv-20.3.1.drv' failed with exit code 1; last 10 log lines:
  SKIPPED [1] tests/unit/activation/conftest.py:249: PowerShell(
  version=FileNotFoundError(2, "No such file or directory: 'pwsh'"),
  creator=CPython3Posix(dest=/build/pytest-of-nixbld/pytest-0/activation-tester-env3/e-$ èрт🚒♞中片-j, clear=False, no_vcs_ignore=False, global=False),
  interpreter=PythonInfo(spec=CPython3.7.9.final.0-64, exe=/nix/store/q5hdqw6bcp3mfzg8l9m2qhra3y892xwm-python3-3.7.9/bin/python3.7, platform=linux, version='3.7.9 (default, Aug 15 2020, 06:36:35) \n[GCC 10.2.0]', encoding_fs_io=utf-8-UTF-8)) is not available due [Errno 2] No such file or directory: 'pwsh': 'pwsh'
  SKIPPED [1] tests/integration/test_run_int.py: need --int option to run
  SKIPPED [1] tests/integration/test_zipapp.py: need --int option to run
  SKIPPED [2] tests/integration/test_zipapp.py:95: need --int option to run
  FAILED tests/unit/activation/test_xonsh.py::test_xonsh[with_prompt] - IndexEr...
  FAILED tests/unit/activation/test_xonsh.py::test_xonsh[no_prompt] - IndexErro...
  ===== 2 failed, 209 passed, 15 skipped, 2 deselected, 1 warning in 17.42s ======
```
