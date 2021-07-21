From: "kodeFant" <kodeFant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing httpie fails on MacOS Big Sur 11.4
Date: Wed, 21 Jul 2021 11:54:19 +0000
Message-ID: <130929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130929
X-GitHub-Login: kodeFant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not able to install `httpie` by simply doing `nix-env -iA nixpkgs.httpie` on MacOS

[log.txt](https://github.com/NixOS/nixpkgs/files/6855339/log.txt)
```bash
installing 'httpie-2.2.0'
these derivations will be built:
  /nix/store/agvgq5vf789msa0v3s7mz213as67yg2k-python3.8-poetry-core-1.0.0.drv
  /nix/store/8ffcx2kn79ywlq9hi9463nlhajgzlkcm-python3.8-pendulum-2.1.2.drv
  /nix/store/s0la3akyxxzp5b45immrl0gz7nl2cdq2-python3.8-maya-0.3.3.drv
  /nix/store/l5vw57fac8dp1ba2578f60izdm184lsl-python3.8-Flask-Common-0.3.0.drv
  /nix/store/3rn4wkr5g2l06klmzgcaa8yhv56spcvc-python3.8-httpbin-0.6.2.drv
  /nix/store/jg5b7zmdphdasxabyrgfcvpvm5adqy6g-python3.8-pytest-httpbin-1.0.0.drv
  /nix/store/0hj22w4s8236mjxammp1dgnmr9prrw7n-httpie-2.2.0.drv
building '/nix/store/agvgq5vf789msa0v3s7mz213as67yg2k-python3.8-poetry-core-1.0.0.drv'...
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/935sadfijbn1hwx2gmfbqra8wbh287qz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vendors/pyproject.toml
patching sources
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/Library/Caches/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.
Processing /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source
    Preparing wheel metadata ... done
Building wheels for collected packages: poetry-core
  Building wheel for poetry-core (PEP 517) ... done
  Created wheel for poetry-core: filename=poetry_core-1.0.0-py2.py3-none-any.whl size=405728 sha256=f2ce890baffdc6f048e1fa2298e21798dfa9465094b6d6c239fc701fbfeac967
  Stored in directory: /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/pip-ephem-wheel-cache-xce5h1rx/wheels/42/d4/e4/483817ebf3cdc2aa2eb66e7d0ad263c8f5ff4013151f0f44b2
Successfully built poetry-core
Finished creating a wheel...
Finished executing pipBuildPhase
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/dist /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source
Processing ./poetry_core-1.0.0-py2.py3-none-any.whl
Installing collected packages: poetry-core
Successfully installed poetry-core-1.0.0
/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source
Finished executing pipInstallPhase
post-installation fixup
strip is /nix/store/bn115amlcmb5dqi81sdhhn1sk01f5llf-cctools-binutils-darwin-927.0.2/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7bppvgky4nwhil0c7y4w31lnmrm7rrh-python3.8-poetry-core-1.0.0/lib 
patching script interpreter paths in /nix/store/z7bppvgky4nwhil0c7y4w31lnmrm7rrh-python3.8-poetry-core-1.0.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom buildPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: poetry.core
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.8.8, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source
plugins: mock-3.2.0
collected 517 items / 10 deselected / 507 selected                             

tests/test_factory.py ......                                             [  1%]
tests/json/test_poetry_schema.py ..                                      [  1%]
tests/masonry/test_api.py ....F...                                       [  3%]
tests/masonry/builders/test_builder.py .......                           [  4%]
tests/masonry/builders/test_complete.py FFF.....                         [  6%]
tests/masonry/builders/test_sdist.py ........................            [ 10%]
tests/masonry/builders/test_wheel.py ................                    [ 14%]
tests/masonry/utils/test_package_include.py .......                      [ 15%]
tests/packages/test_dependency.py ....................                   [ 19%]
tests/packages/test_directory_dependency.py ....                         [ 20%]
tests/packages/test_file_dependency.py .....                             [ 21%]
tests/packages/test_main.py ......................                       [ 25%]
tests/packages/test_package.py .....................                     [ 29%]
tests/packages/test_url_dependency.py ..                                 [ 29%]
tests/packages/test_vcs_dependency.py .......                            [ 31%]
tests/packages/constraints/test_constraint.py ......                     [ 32%]
tests/packages/constraints/test_main.py ..........                       [ 34%]
tests/packages/constraints/test_multi_constraint.py ....                 [ 35%]
tests/packages/constraints/test_union_constraint.py ...                  [ 35%]
tests/packages/utils/test_utils.py ...                                   [ 36%]
tests/packages/utils/test_utils_link.py .                                [ 36%]
tests/packages/utils/test_utils_urls.py .s........s                      [ 38%]
tests/pyproject/test_pyproject_toml.py ........                          [ 40%]
tests/pyproject/test_pyproject_toml_file.py ...                          [ 41%]
tests/semver/test_main.py .............................................. [ 50%]
......................................                                   [ 57%]
tests/semver/test_parse_constraint.py ....................               [ 61%]
tests/semver/test_version.py ........................                    [ 66%]
tests/semver/test_version_range.py ....                                  [ 67%]
tests/spdx/test_license.py ........                                      [ 68%]
tests/spdx/test_main.py .....                                            [ 69%]
tests/utils/test_helpers.py .                                            [ 69%]
tests/vcs/test_vcs.py .......................................            [ 77%]
tests/version/test_markers.py .......................................... [ 85%]
...............................................                          [ 95%]
tests/version/test_requirements.py .........................             [100%]

=================================== FAILURES ===================================
__________________________ test_build_wheel_extended ___________________________

    @pytest.mark.skipif(
        sys.platform == "win32"
        and sys.version_info <= (3, 6)
        or platform.python_implementation().lower() == "pypy",
        reason="Disable test on Windows for Python <=3.6 and for PyPy",
    )
    def test_build_wheel_extended():
        with temporary_directory() as tmp_dir, cwd(os.path.join(fixtures, "extended")):
>           filename = api.build_wheel(tmp_dir)

tests/masonry/test_api.py:76: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
poetry/core/masonry/api.py:57: in build_wheel
    return unicode(WheelBuilder.make_in(poetry, Path(wheel_directory)))
poetry/core/masonry/builders/wheel.py:59: in make_in
    wb.build()
poetry/core/masonry/builders/wheel.py:89: in build
    self._build(zip_file)
poetry/core/masonry/builders/wheel.py:121: in _build
    self._run_build_command(setup)
poetry/core/masonry/builders/wheel.py:149: in _run_build_command
    subprocess.check_call(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

popenargs = (['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-...b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build'],)
kwargs = {}, retcode = 1
cmd = ['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-c...'-b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build']

    def check_call(*popenargs, **kwargs):
        """Run command with arguments.  Wait for command to complete.  If
        the exit code was zero then return, otherwise raise
        CalledProcessError.  The CalledProcessError object will have the
        return code in the returncode attribute.
    
        The arguments are the same as for the call function.  Example:
    
        check_call(["ls", "-l"])
        """
        retcode = call(*popenargs, **kwargs)
        if retcode:
            cmd = kwargs.get("args")
            if cmd is None:
                cmd = popenargs[0]
>           raise CalledProcessError(retcode, cmd)
E           subprocess.CalledProcessError: Command '['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/setup.py', 'build', '-b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build']' returned non-zero exit status 1.

/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/subprocess.py:364: CalledProcessError
----------------------------- Captured stdout call -----------------------------
running build
running build_py
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/lib.macosx-10.6-x86_64-3.8
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/lib.macosx-10.6-x86_64-3.8/extended
copying extended/__init__.py -> /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/lib.macosx-10.6-x86_64-3.8/extended
copying extended/extended.c -> /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/lib.macosx-10.6-x86_64-3.8/extended
running build_ext
building 'extended.extended' extension
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/temp.macosx-10.6-x86_64-3.8
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/temp.macosx-10.6-x86_64-3.8/extended
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/include/python3.8 -c extended/extended.c -o /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/temp.macosx-10.6-x86_64-3.8/extended/extended.o
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/temp.macosx-10.6-x86_64-3.8/extended/extended.o -L/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib -o /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/lib.macosx-10.6-x86_64-3.8/extended/extended.cpython-38-darwin.so
----------------------------- Captured stderr call -----------------------------
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
extended/extended.c:13:9: warning: incompatible pointer to integer conversion initializing 'int' with an expression of type 'void *' [-Wint-conversion]
        NULL,
        ^~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types/_null.h:29:15: note: expanded from macro 'NULL'
#define NULL  __DARWIN_NULL
              ^~~~~~~~~~~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types.h:52:23: note: expanded from macro '__DARWIN_NULL'
#define __DARWIN_NULL ((void *)0)
                      ^~~~~~~~~~~
1 warning generated.
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
____________________________ test_wheel_c_extension ____________________________

    @pytest.mark.skipif(
        sys.platform == "win32"
        and sys.version_info <= (3, 6)
        or platform.python_implementation().lower() == "pypy",
        reason="Disable test on Windows for Python <=3.6 and for PyPy",
    )
    def test_wheel_c_extension():
        module_path = fixtures_dir / "extended"
        builder = Builder(Factory().create_poetry(module_path))
>       builder.build(fmt="all")

tests/masonry/builders/test_complete.py:50: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
poetry/core/masonry/builder.py:30: in build
    builder(self._poetry, executable=executable).build()
poetry/core/masonry/builders/wheel.py:89: in build
    self._build(zip_file)
poetry/core/masonry/builders/wheel.py:121: in _build
    self._run_build_command(setup)
poetry/core/masonry/builders/wheel.py:149: in _run_build_command
    subprocess.check_call(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

popenargs = (['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-...b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build'],)
kwargs = {}, retcode = 1
cmd = ['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-c...'-b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build']

    def check_call(*popenargs, **kwargs):
        """Run command with arguments.  Wait for command to complete.  If
        the exit code was zero then return, otherwise raise
        CalledProcessError.  The CalledProcessError object will have the
        return code in the returncode attribute.
    
        The arguments are the same as for the call function.  Example:
    
        check_call(["ls", "-l"])
        """
        retcode = call(*popenargs, **kwargs)
        if retcode:
            cmd = kwargs.get("args")
            if cmd is None:
                cmd = popenargs[0]
>           raise CalledProcessError(retcode, cmd)
E           subprocess.CalledProcessError: Command '['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/setup.py', 'build', '-b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build']' returned non-zero exit status 1.

/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/subprocess.py:364: CalledProcessError
----------------------------- Captured stdout call -----------------------------
running build
running build_py
running build_ext
building 'extended.extended' extension
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/include/python3.8 -c extended/extended.c -o /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/temp.macosx-10.6-x86_64-3.8/extended/extended.o
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/temp.macosx-10.6-x86_64-3.8/extended/extended.o -L/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib -o /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/extended/build/lib.macosx-10.6-x86_64-3.8/extended/extended.cpython-38-darwin.so
----------------------------- Captured stderr call -----------------------------
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
extended/extended.c:13:9: warning: incompatible pointer to integer conversion initializing 'int' with an expression of type 'void *' [-Wint-conversion]
        NULL,
        ^~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types/_null.h:29:15: note: expanded from macro 'NULL'
#define NULL  __DARWIN_NULL
              ^~~~~~~~~~~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types.h:52:23: note: expanded from macro '__DARWIN_NULL'
#define __DARWIN_NULL ((void *)0)
                      ^~~~~~~~~~~
1 warning generated.
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
------------------------------ Captured log call -------------------------------
WARNING  poetry.core.masonry.builders.sdist:sdist.py:212 A setup.py file already exists. Using it.
_____________________ test_wheel_c_extension_with_no_setup _____________________

    @pytest.mark.skipif(
        sys.platform == "win32"
        and sys.version_info <= (3, 6)
        or platform.python_implementation().lower() == "pypy",
        reason="Disable test on Windows for Python <=3.6 and for PyPy",
    )
    def test_wheel_c_extension_with_no_setup():
        module_path = fixtures_dir / "extended_with_no_setup"
        builder = Builder(Factory().create_poetry(module_path))
>       builder.build(fmt="all")

tests/masonry/builders/test_complete.py:107: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
poetry/core/masonry/builder.py:30: in build
    builder(self._poetry, executable=executable).build()
poetry/core/masonry/builders/wheel.py:85: in build
    self._build(zip_file)
poetry/core/masonry/builders/wheel.py:111: in _build
    self._run_build_script(self._package.build_script)
poetry/core/masonry/builders/wheel.py:161: in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

popenargs = (['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', 'build.py'],)
kwargs = {}, retcode = 1
cmd = ['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', 'build.py']

    def check_call(*popenargs, **kwargs):
        """Run command with arguments.  Wait for command to complete.  If
        the exit code was zero then return, otherwise raise
        CalledProcessError.  The CalledProcessError object will have the
        return code in the returncode attribute.
    
        The arguments are the same as for the call function.  Example:
    
        check_call(["ls", "-l"])
        """
        retcode = call(*popenargs, **kwargs)
        if retcode:
            cmd = kwargs.get("args")
            if cmd is None:
                cmd = popenargs[0]
>           raise CalledProcessError(retcode, cmd)
E           subprocess.CalledProcessError: Command '['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', 'build.py']' returned non-zero exit status 1.

/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/subprocess.py:364: CalledProcessError
----------------------------- Captured stderr call -----------------------------
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
extended/extended.c:13:9: warning: incompatible pointer to integer conversion initializing 'int' with an expression of type 'void *' [-Wint-conversion]
        NULL,
        ^~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types/_null.h:29:15: note: expanded from macro 'NULL'
#define NULL  __DARWIN_NULL
              ^~~~~~~~~~~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types.h:52:23: note: expanded from macro '__DARWIN_NULL'
#define __DARWIN_NULL ((void *)0)
                      ^~~~~~~~~~~
1 warning generated.
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
Traceback (most recent call last):
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/unixccompiler.py", line 200, in link
    self.spawn(linker + ld_args)
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/ccompiler.py", line 910, in spawn
    spawn(cmd, dry_run=self.dry_run)
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/spawn.py", line 36, in spawn
    _spawn_posix(cmd, search_path, dry_run=dry_run)
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/spawn.py", line 157, in _spawn_posix
    raise DistutilsExecError(
distutils.errors.DistutilsExecError: command 'clang' failed with exit status 1

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "build.py", line 30, in <module>
    build()
  File "build.py", line 18, in build
    cmd.run()
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/command/build_ext.py", line 340, in run
    self.build_extensions()
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/command/build_ext.py", line 449, in build_extensions
    self._build_extensions_serial()
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/command/build_ext.py", line 474, in _build_extensions_serial
    self.build_extension(ext)
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/command/build_ext.py", line 550, in build_extension
    self.compiler.link_shared_object(
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/ccompiler.py", line 713, in link_shared_object
    self.link(CCompiler.SHARED_OBJECT, objects,
  File "/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/distutils/unixccompiler.py", line 202, in link
    raise LinkError(msg)
distutils.errors.LinkError: command 'clang' failed with exit status 1
______________________ test_wheel_c_extension_src_layout _______________________

    @pytest.mark.skipif(
        sys.platform == "win32"
        and sys.version_info <= (3, 6)
        or platform.python_implementation().lower() == "pypy",
        reason="Disable test on Windows for Python <=3.6 and for PyPy",
    )
    def test_wheel_c_extension_src_layout():
        module_path = fixtures_dir / "src_extended"
        builder = Builder(Factory().create_poetry(module_path))
>       builder.build(fmt="all")

tests/masonry/builders/test_complete.py:164: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
poetry/core/masonry/builder.py:30: in build
    builder(self._poetry, executable=executable).build()
poetry/core/masonry/builders/wheel.py:89: in build
    self._build(zip_file)
poetry/core/masonry/builders/wheel.py:121: in _build
    self._run_build_command(setup)
poetry/core/masonry/builders/wheel.py:149: in _run_build_command
    subprocess.check_call(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

popenargs = (['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-...'/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build'],)
kwargs = {}, retcode = 1
cmd = ['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-c..., '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build']

    def check_call(*popenargs, **kwargs):
        """Run command with arguments.  Wait for command to complete.  If
        the exit code was zero then return, otherwise raise
        CalledProcessError.  The CalledProcessError object will have the
        return code in the returncode attribute.
    
        The arguments are the same as for the call function.  Example:
    
        check_call(["ls", "-l"])
        """
        retcode = call(*popenargs, **kwargs)
        if retcode:
            cmd = kwargs.get("args")
            if cmd is None:
                cmd = popenargs[0]
>           raise CalledProcessError(retcode, cmd)
E           subprocess.CalledProcessError: Command '['/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/bin/python3.8', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/setup.py', 'build', '-b', '/private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build']' returned non-zero exit status 1.

/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib/python3.8/subprocess.py:364: CalledProcessError
----------------------------- Captured stdout call -----------------------------
running build
running build_py
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/lib.macosx-10.6-x86_64-3.8
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/lib.macosx-10.6-x86_64-3.8/extended
copying src/extended/__init__.py -> /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/lib.macosx-10.6-x86_64-3.8/extended
copying src/extended/extended.c -> /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/lib.macosx-10.6-x86_64-3.8/extended
running build_ext
building 'extended.extended' extension
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/temp.macosx-10.6-x86_64-3.8
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/temp.macosx-10.6-x86_64-3.8/src
creating /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/temp.macosx-10.6-x86_64-3.8/src/extended
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/include/python3.8 -c src/extended/extended.c -o /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/temp.macosx-10.6-x86_64-3.8/src/extended/extended.o
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/temp.macosx-10.6-x86_64-3.8/src/extended/extended.o -L/nix/store/kgixss1lmrfs7jbq955hz4k3jjibijpn-python3-3.8.8/lib -o /private/tmp/nix-build-python3.8-poetry-core-1.0.0.drv-0/source/tests/masonry/builders/fixtures/src_extended/build/lib.macosx-10.6-x86_64-3.8/extended/extended.cpython-38-darwin.so
----------------------------- Captured stderr call -----------------------------
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
src/extended/extended.c:13:9: warning: incompatible pointer to integer conversion initializing 'int' with an expression of type 'void *' [-Wint-conversion]
        NULL,
        ^~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types/_null.h:29:15: note: expanded from macro 'NULL'
#define NULL  __DARWIN_NULL
              ^~~~~~~~~~~~~
/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/include/sys/_types.h:52:23: note: expanded from macro '__DARWIN_NULL'
#define __DARWIN_NULL ((void *)0)
                      ^~~~~~~~~~~
1 warning generated.
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1k/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-osx-10.8.5/lib'
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
=========================== short test summary info ============================
FAILED tests/masonry/test_api.py::test_build_wheel_extended - subprocess.Call...
FAILED tests/masonry/builders/test_complete.py::test_wheel_c_extension - subp...
FAILED tests/masonry/builders/test_complete.py::test_wheel_c_extension_with_no_setup
FAILED tests/masonry/builders/test_complete.py::test_wheel_c_extension_src_layout
=========== 4 failed, 501 passed, 2 skipped, 10 deselected in 5.39s ============
builder for '/nix/store/agvgq5vf789msa0v3s7mz213as67yg2k-python3.8-poetry-core-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/8ffcx2kn79ywlq9hi9463nlhajgzlkcm-python3.8-pendulum-2.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s0la3akyxxzp5b45immrl0gz7nl2cdq2-python3.8-maya-0.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l5vw57fac8dp1ba2578f60izdm184lsl-python3.8-Flask-Common-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3rn4wkr5g2l06klmzgcaa8yhv56spcvc-python3.8-httpbin-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jg5b7zmdphdasxabyrgfcvpvm5adqy6g-python3.8-pytest-httpbin-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hj22w4s8236mjxammp1dgnmr9prrw7n-httpie-2.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0hj22w4s8236mjxammp1dgnmr9prrw7n-httpie-2.2.0.drv' failed

```
@antono
@schneefux
@SuperSandro2000

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(larslilloulvestad): `"darwin, nixos-20.09.4393.068984c00e0, nixpkgs-20.09"`
 - nixpkgs: `/Users/larslilloulvestad/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130929
