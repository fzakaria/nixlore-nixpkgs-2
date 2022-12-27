From: "pratikgajjar" <pratikgajjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.psutil` is causing segfaults on darwin
Date: Tue, 27 Dec 2022 18:41:57 +0000
Message-ID: <146760.c1366100519@nixpkgs.nixlore.dev>
In-Reply-To: <146760@nixpkgs.nixlore.dev>
References: <146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146760#issuecomment-1366100519
X-GitHub-Login: pratikgajjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Package operations: 48 installs, 0 updates, 0 removals

  • Installing psutil (5.9.1): Failed

  CalledProcessError

  Command '['/Users/pratikgajjar/.venv/bin/python', '-m', 'pip', 'install', '--use-pep517', '--disable-pip-version-check', '--prefix', '/Users/pratikgajjar/.venv', '--no-deps', '/Users/pratikgajjar/Library/Caches/pypoetry/artifacts/2c/c1/7d/613aa355414622095ce2c5f0fcf5e6541a40ca83ca5cb6ef7d7d554cba/psutil-5.9.1.tar.gz']' returned non-zero exit status 1.

  at /opt/homebrew/Cellar/python@3.10/3.10.6_2/Frameworks/Python.framework/Versions/3.10/lib/python3.10/subprocess.py:524 in run
       520│             # We don't call process.wait() as .__exit__ does that for us.
       521│             raise
       522│         retcode = process.poll()
       523│         if check and retcode:
    →  524│             raise CalledProcessError(retcode, process.args,
       525│                                      output=stdout, stderr=stderr)
       526│     return CompletedProcess(process.args, retcode, stdout, stderr)
       527│
       528│

The following error occurred when trying to handle this error:


  EnvCommandError

  Command ['/Users/pratikgajjar/.venv/bin/python', '-m', 'pip', 'install', '--use-pep517', '--disable-pip-version-check', '--prefix', '/Users/pratikgajjar/.venv', '--no-deps', '/Users/pratikgajjar/Library/Caches/pypoetry/artifacts/2c/c1/7d/613aa355414622095ce2c5f0fcf5e6541a40ca83ca5cb6ef7d7d554cba/psutil-5.9.1.tar.gz'] errored with the following return code 1, and output:
  Processing /Users/pratikgajjar/Library/Caches/pypoetry/artifacts/2c/c1/7d/613aa355414622095ce2c5f0fcf5e6541a40ca83ca5cb6ef7d7d554cba/psutil-5.9.1.tar.gz
    Installing build dependencies: started
    Installing build dependencies: finished with status 'done'
    Getting requirements to build wheel: started
    Getting requirements to build wheel: finished with status 'done'
    Preparing metadata (pyproject.toml): started
    Preparing metadata (pyproject.toml): finished with status 'done'
  Building wheels for collected packages: psutil
    Building wheel for psutil (pyproject.toml): started
    Building wheel for psutil (pyproject.toml): finished with status 'error'
    error: subprocess-exited-with-error

    × Building wheel for psutil (pyproject.toml) did not run successfully.
    │ exit code: 1
    ╰─> [51 lines of output]
        running bdist_wheel
        running build
        running build_py
        creating build
        creating build/lib.macosx-12-arm64-cpython-310
        creating build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_pswindows.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_common.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/__init__.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_psosx.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_psbsd.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_psaix.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_pslinux.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_compat.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_psposix.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        copying psutil/_pssunos.py -> build/lib.macosx-12-arm64-cpython-310/psutil
        creating build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_contracts.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_connections.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/runner.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_unicode.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_misc.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_posix.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_linux.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_sunos.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/__init__.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_aix.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_process.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_bsd.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_system.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_osx.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_memleaks.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_windows.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/__main__.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/foo.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        copying psutil/tests/test_testutils.py -> build/lib.macosx-12-arm64-cpython-310/psutil/tests
        running build_ext
        building 'psutil._psutil_osx' extension
        creating build/temp.macosx-12-arm64-cpython-310
        creating build/temp.macosx-12-arm64-cpython-310/psutil
        creating build/temp.macosx-12-arm64-cpython-310/psutil/arch
        creating build/temp.macosx-12-arm64-cpython-310/psutil/arch/osx
        clang -Wno-unused-result -Wsign-compare -Wunreachable-code -fno-common -dynamic -DNDEBUG -g -fwrapv -O3 -Wall -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX12.sdk -I/opt/homebrew/Cellar/gdal/3.5.2/include -I/opt/homebrew/opt/openssl@3/include -DPSUTIL_POSIX=1 -DPSUTIL_SIZEOF_PID_T=4 -DPSUTIL_VERSION=591 -DPSUTIL_OSX=1 -I/Users/pratikgajjar/-root/.venv/include -I/opt/homebrew/opt/python@3.10/Frameworks/Python.framework/Versions/3.10/include/python3.10 -c psutil/_psutil_common.c -o build/temp.macosx-12-arm64-cpython-310/psutil/_psutil_common.o
        clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
        clang -Wno-unused-result -Wsign-compare -Wunreachable-code -fno-common -dynamic -DNDEBUG -g -fwrapv -O3 -Wall -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX12.sdk -I/opt/homebrew/Cellar/gdal/3.5.2/include -I/opt/homebrew/opt/openssl@3/include -DPSUTIL_POSIX=1 -DPSUTIL_SIZEOF_PID_T=4 -DPSUTIL_VERSION=591 -DPSUTIL_OSX=1 -I/Users/pratikgajjar/-root/.venv/include -I/opt/homebrew/opt/python@3.10/Frameworks/Python.framework/Versions/3.10/include/python3.10 -c psutil/_psutil_osx.c -o build/temp.macosx-12-arm64-cpython-310/psutil/_psutil_osx.o
        clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
        psutil/_psutil_osx.c:31:10: fatal error: 'IOKit/IOKitLib.h' file not found
        #include <IOKit/IOKitLib.h>
                 ^~~~~~~~~~~~~~~~~~
        1 error generated.
        error: command '/nix/store/b9bh3z78rqff14bf0fd78xb07b5cnwdw-clang-wrapper-11.1.0/bin/clang' failed with exit code 1
        [end of output]

    note: This error originates from a subprocess, and is likely not a problem with pip.
    ERROR: Failed building wheel for psutil
  Failed to build psutil
  ERROR: Could not build wheels for psutil, which is required to install pyproject.toml-based projects


  at /opt/homebrew/Cellar/poetry/1.2.1/libexec/lib/python3.10/site-packages/poetry/utils/env.py:1476 in _run
      1472│                 output = subprocess.check_output(
      1473│                     command, stderr=subprocess.STDOUT, env=env, **kwargs
      1474│                 )
      1475│         except CalledProcessError as e:
    → 1476│             raise EnvCommandError(e, input=input_)
      1477│
      1478│         return decode(output)
      1479│
      1480│     def execute(self, bin: str, *args: str, **kwargs: Any) -> int:

The following error occurred when trying to handle this error:


  PoetryException

  Failed to install /Users/pratikgajjar/Library/Caches/pypoetry/artifacts/2c/c1/7d/613aa355414622095ce2c5f0fcf5e6541a40ca83ca5cb6ef7d7d554cba/psutil-5.9.1.tar.gz

  at /opt/homebrew/Cellar/poetry/1.2.1/libexec/lib/python3.10/site-packages/poetry/utils/pip.py:51 in pip_install
       47│
       48│     try:
       49│         return environment.run_pip(*args)
       50│     except EnvCommandError as e:
    →  51│         raise PoetryException(f"Failed to install {path.as_posix()}") from e

```
Not sure if related I am getting this error
