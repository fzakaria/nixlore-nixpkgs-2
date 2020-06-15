From: "jnoortheen" <jnoortheen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install xonsh shell from unstable channel
Date: Mon, 15 Jun 2020 21:06:45 +0000
Message-ID: <90533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90533
X-GitHub-Login: jnoortheen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -f <nixos-unstable> -iA xonsh

**Expected behavior**
installs the shell

**Screenshots**

traceback of the whole error
❯ nix-env -f "<unstable>" -iA xonsh
installing 'xonsh-0.9.18'
these derivations will be built:
/nix/store/jl4ilf8543n12hap1fknyn87kzcjal4m-python3.7-pytest-rerunfailures-8.0.drv
/nix/store/kv39kvh06xpc493gir9gvfrq78s13s66-xonsh-0.9.18.drv
building '/nix/store/jl4ilf8543n12hap1fknyn87kzcjal4m-python3.7-pytest-rerunfailures-8.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/lcv1qz3lc92jkpby2wjrvalcmbhgral4-pytest-rerunfailures-8.0.tar.gz
source root is pytest-rerunfailures-8.0
setting SOURCE_DATE_EPOCH to timestamp 1574086443 of file pytest-rerunfailures-8.0/setup.cfg
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
copying pytest_rerunfailures.py -> build/lib
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
copying build/lib/pytest_rerunfailures.py -> build/bdist.linux-x86_64/wheel
running install_egg_info
running egg_info
writing pytest_rerunfailures.egg-info/PKG-INFO
writing dependency_links to pytest_rerunfailures.egg-info/dependency_links.txt
writing entry points to pytest_rerunfailures.egg-info/entry_points.txt
writing requirements to pytest_rerunfailures.egg-info/requires.txt
writing top-level names to pytest_rerunfailures.egg-info/top_level.txt
reading manifest file 'pytest_rerunfailures.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'pytest_rerunfailures.egg-info/SOURCES.txt'
Copying pytest_rerunfailures.egg-info to build/bdist.linux-x86_64/wheel/pytest_rerunfailures-8.0-py3.7.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/pytest_rerunfailures-8.0.dist-info/WHEEL
creating 'dist/pytest_rerunfailures-8.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pytest_rerunfailures.py'
adding 'pytest_rerunfailures-8.0.dist-info/LICENSE'
adding 'pytest_rerunfailures-8.0.dist-info/METADATA'
adding 'pytest_rerunfailures-8.0.dist-info/WHEEL'
adding 'pytest_rerunfailures-8.0.dist-info/entry_points.txt'
adding 'pytest_rerunfailures-8.0.dist-info/top_level.txt'
adding 'pytest_rerunfailures-8.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/pytest-rerunfailures-8.0/dist /build/pytest-rerunfailures-8.0
Processing ./pytest_rerunfailures-8.0-py2.py3-none-any.whl
Requirement already satisfied: pytest>=4.4 in /nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages (from pytest-rerunfailures==8.0) (5.4.2)
Requirement already satisfied: setuptools>=40.0 in /nix/store/ih24yd9fl813ca6h72f9ly0snsvh72zn-python3.7-setuptools-46.1.3/lib/python3.7/site-packages (from pytest-rerunfailures==8.0) (46.1.3.post20200524)
Requirement already satisfied: py>=1.5.0 in /nix/store/iz9rszhskfwlc38yfg59y72wmm20r0aj-python3.7-py-1.8.1/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (1.8.1)
Requirement already satisfied: wcwidth in /nix/store/m2i4ks0pd6mjxn0vq2ya532iil4wdlij-python3.7-wcwidth-0.1.9/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (0.1.9)
Requirement already satisfied: more-itertools>=4.0.0 in /nix/store/p14q0r5bifm55xrhxr4rzsk3gr975i1i-python3.7-more-itertools-8.0.2/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (8.0.2)
Requirement already satisfied: pluggy<1.0,>=0.12 in /nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (0.13.1)
Requirement already satisfied: importlib-metadata>=0.12; python_version < "3.8" in /nix/store/kxbj445pjwvgnvs1prpw1rblh6xip6d3-python3.7-importlib-metadata-1.5.0/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (1.5.0)
Requirement already satisfied: attrs>=17.4.0 in /nix/store/g4r8gcawlpmhd7xh4pyvylww4b8g1aha-python3.7-attrs-19.3.0/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (19.3.0)
Requirement already satisfied: packaging in /nix/store/lajh6wz7kw7ydd5y2qvnrgxv0gq4gjg8-python3.7-packaging-20.3/lib/python3.7/site-packages (from pytest>=4.4->pytest-rerunfailures==8.0) (20.3)
Requirement already satisfied: zipp>=0.5 in /nix/store/vbm6skbgpnnpxdhpbjii9vzzmbjkg1f6-python3.7-zipp-0.6.0/lib/python3.7/site-packages (from importlib-metadata>=0.12; python_version < "3.8"->pytest>=4.4->pytest-rerunfailures==8.0) (0.6.0)
Requirement already satisfied: six in /nix/store/6qv7vg4q90rq9lkvfm6hkigjrbv1b51n-python3.7-six-1.14.0/lib/python3.7/site-packages (from packaging->pytest>=4.4->pytest-rerunfailures==8.0) (1.14.0)
Requirement already satisfied: pyparsing>=2.0.2 in /nix/store/xp6j8lfrid83i92913gi4p7bia0ci00b-python3.7-pyparsing-2.4.6/lib/python3.7/site-packages (from packaging->pytest>=4.4->pytest-rerunfailures==8.0) (2.4.6)
Installing collected packages: pytest-rerunfailures
Successfully installed pytest-rerunfailures-8.0
/build/pytest-rerunfailures-8.0
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0
strip is /nix/store/0x8pbk0578knfpxf9gbl0lhmpynh2947-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib
patching script interpreter paths in /nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0
checking for references to /build/ in /nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-rerunfailures-8.0
plugins: rerunfailures-8.0
collected 37 items

test_pytest_rerunfailures.py ..............................FFFF...       [100%]

=================================== FAILURES ===================================
_______________ test_rerun_on_setup_class_with_error_with_reruns _______________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_setup_class_with_error_with_reruns0')>

def test_rerun_on_setup_class_with_error_with_reruns(testdir):
"""
Case: setup_class throwing error on the first execution for parametrized test
"""
testdir.makepyfile("""
import pytest

pass_fixture = False

class TestFoo(object):
@classmethod
def setup_class(cls):
global pass_fixture
if not pass_fixture:
pass_fixture = True
assert False
assert True
@pytest.mark.parametrize('param', [1, 2, 3])
def test_pass(self, param):
assert param""")
result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=3, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:294:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:27: in assert_outcomes
outcomes = result.parseoutcomes()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=59 len(stderr.lines)=82 duration=0.09s>

def parseoutcomes(self) -> Dict[str, int]:
"""Return a dictionary of outcomestring->num from parsing the terminal
output that the test process produced.

"""
for line in reversed(self.outlines):
if rex_session_duration.search(line):
outcomes = rex_outcome.findall(line)
ret = {noun: int(count) for (count, noun) in outcomes}
break
else:
>           raise ValueError("Pytest terminal summary report not found")
E           ValueError: Pytest terminal summary report not found

/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py:446: ValueError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_setup_class_with_error_with_reruns0
plugins: rerunfailures-8.0
collected 3 items

test_rerun_on_setup_class_with_error_with_reruns.py R
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 932, in runpytest_inprocess
reprec = self.inline_run(*args, **kwargs)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 898, in inline_run
ret = pytest.main(list(args), plugins=plugins)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/config/__init__.py", line 125,in main
config=config
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
return self._hookexec(self, self.get_hookimpls(), kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
return self._inner_hookexec(hook, methods, kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
res = hook_impl.function(*args)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 240, in pytest_cmdline_main
return wrap_session(config, _main)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 229, in wrap_session
session=session, exitstatus=session.exitstatus
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
return self._hookexec(self, self.get_hookimpls(), kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
return self._inner_hookexec(hook, methods, kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
result = func()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 203, in _multicall
gen.send(outcome)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/terminal.py", line 717, in pytest_sessionfinish
outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
res = hook_impl.function(*args)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 80, in pytest_sessionfinish
session._setupstate.teardown_all()
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 335, in teardown_all
self._pop_and_teardown()
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 310, in _pop_and_teardown
self._teardown_with_finalization(colitem)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 328, in _teardown_with_finalization
self._callfinalizers(colitem)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 325, in _callfinalizers
raise exc
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 318, in _callfinalizers
fin()
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/fixtures.py", line 881, in finish
hook.pytest_fixture_post_finalizer(fixturedef=self, request=request)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
return self._hookexec(self, self.get_hookimpls(), kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
return self._inner_hookexec(hook, methods, kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
result = func()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
res = hook_impl.function(*args)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/setuponly.py", line 38, in pytest_fixture_post_finalizer
if fixturedef.cached_result is not None:
AttributeError: 'FixtureDef' object has no attribute 'cached_result'
___________ test_rerun_on_class_scope_fixture_with_error_with_reruns ___________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_class_scope_fixture_with_error_with_reruns0')>

def test_rerun_on_class_scope_fixture_with_error_with_reruns(testdir):
"""
Case: Class scope fixture throwing error on the first execution for parametrized test
"""
testdir.makepyfile("""
import pytest

pass_fixture = False

class TestFoo(object):

@pytest.fixture(scope="class")
def setup_fixture(self):
global pass_fixture
if not pass_fixture:
pass_fixture = True
assert False
assert True
@pytest.mark.parametrize('param', [1, 2, 3])
def test_pass(self, setup_fixture, param):
assert param""")
result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=3, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:319:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:27: in assert_outcomes
outcomes = result.parseoutcomes()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=59 len(stderr.lines)=82 duration=0.09s>

def parseoutcomes(self) -> Dict[str, int]:
"""Return a dictionary of outcomestring->num from parsing the terminal
output that the test process produced.

"""
for line in reversed(self.outlines):
if rex_session_duration.search(line):
outcomes = rex_outcome.findall(line)
ret = {noun: int(count) for (count, noun) in outcomes}
break
else:
>           raise ValueError("Pytest terminal summary report not found")
E           ValueError: Pytest terminal summary report not found

/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py:446: ValueError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_class_scope_fixture_with_error_with_reruns0
plugins: rerunfailures-8.0
collected 3 items

test_rerun_on_class_scope_fixture_with_error_with_reruns.py R
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 932, in runpytest_inprocess
reprec = self.inline_run(*args, **kwargs)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 898, in inline_run
ret = pytest.main(list(args), plugins=plugins)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/config/__init__.py", line 125,in main
config=config
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
return self._hookexec(self, self.get_hookimpls(), kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
return self._inner_hookexec(hook, methods, kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
res = hook_impl.function(*args)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 240, in pytest_cmdline_main
return wrap_session(config, _main)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 229, in wrap_session
session=session, exitstatus=session.exitstatus
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
return self._hookexec(self, self.get_hookimpls(), kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
return self._inner_hookexec(hook, methods, kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
result = func()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 203, in _multicall
gen.send(outcome)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/terminal.py", line 717, in pytest_sessionfinish
outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
res = hook_impl.function(*args)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 80, in pytest_sessionfinish
session._setupstate.teardown_all()
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 335, in teardown_all
self._pop_and_teardown()
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 310, in _pop_and_teardown
self._teardown_with_finalization(colitem)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 328, in _teardown_with_finalization
self._callfinalizers(colitem)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 325, in _callfinalizers
raise exc
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 318, in _callfinalizers
fin()
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/fixtures.py", line 881, in finish
hook.pytest_fixture_post_finalizer(fixturedef=self, request=request)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
return self._hookexec(self, self.get_hookimpls(), kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
return self._inner_hookexec(hook, methods, kwargs)
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
result = func()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
return outcome.get_result()
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
raise ex[1].with_traceback(ex[2])
File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
res = hook_impl.function(*args)
File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/setuponly.py", line 38, in pytest_fixture_post_finalizer
if fixturedef.cached_result is not None:
AttributeError: 'FixtureDef' object has no attribute 'cached_result'
___________________ test_rerun_on_module_fixture_with_reruns ___________________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_module_fixture_with_reruns0')>

def test_rerun_on_module_fixture_with_reruns(testdir):
"""
Case: Module scope fixture is not re-executed when class scope fixture throwing error on the first execution
for parametrized test
"""
testdir.makepyfile("""
import pytest

pass_fixture = False

@pytest.fixture(scope='module')
def module_fixture():
assert not pass_fixture

class TestFoo(object):
@pytest.fixture(scope="class")
def setup_fixture(self):
global pass_fixture
if not pass_fixture:
pass_fixture = True
assert False
assert True
def test_pass_1(self, module_fixture, setup_fixture):
assert True

def test_pass_2(self, module_fixture, setup_fixture):
assert True""")
result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=2, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:350:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

result = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=61 len(stderr.lines)=0 duration=0.93s>
passed = 2, skipped = 0, failed = 0, error = 0, xfailed = 0, xpassed = 0
rerun = 1

def assert_outcomes(result, passed=1, skipped=0, failed=0, error=0, xfailed=0,
xpassed=0, rerun=0):
outcomes = result.parseoutcomes()
>       assert outcomes.get('passed', 0) == passed
E       AssertionError: assert 0 == 2
E        +  where 0 = <built-in method get of dict object at 0x7ffff5838730>('passed', 0)
E        +    where <built-in method get of dict object at 0x7ffff5838730> = {'error': 1, 'rerun': 2}.get

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:28: AssertionError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_module_fixture_with_reruns0
plugins: rerunfailures-8.0
collected 2 items

test_rerun_on_module_fixture_with_reruns.py RER
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object

========================== 1 error, 2 rerun in 0.87s ===========================
__________________ test_rerun_on_session_fixture_with_reruns ___________________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_session_fixture_with_reruns0')>

def test_rerun_on_session_fixture_with_reruns(testdir):
"""
Case: Module scope fixture is not re-executed when class scope fixture throwing error on the first execution
for parametrized test
"""
testdir.makepyfile("""
import pytest

pass_fixture = False

@pytest.fixture(scope='session')
def session_fixture():
assert not pass_fixture

class TestFoo(object):
@pytest.fixture(scope="class")
def setup_fixture(self):
global pass_fixture
if not pass_fixture:
pass_fixture = True
assert False
assert True

def test_pass_1(self, session_fixture, setup_fixture):
assert True
def test_pass_2(self, session_fixture, setup_fixture):
assert True""")
result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=2, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:381:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

result = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=61 len(stderr.lines)=0 duration=1.01s>
passed = 2, skipped = 0, failed = 0, error = 0, xfailed = 0, xpassed = 0
rerun = 1

def assert_outcomes(result, passed=1, skipped=0, failed=0, error=0, xfailed=0,
xpassed=0, rerun=0):
outcomes = result.parseoutcomes()
>       assert outcomes.get('passed', 0) == passed
E       AssertionError: assert 0 == 2
E        +  where 0 = <built-in method get of dict object at 0x7ffff5188460>('passed', 0)
E        +    where <built-in method get of dict object at 0x7ffff5188460> = {'error': 1, 'rerun': 2}.get

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:28: AssertionError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_session_fixture_with_reruns0
plugins: rerunfailures-8.0
collected 2 items

test_rerun_on_session_fixture_with_reruns.py RER
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object

========================== 1 error, 2 rerun in 0.95s ===========================
=============================== warnings summary ===============================
test_pytest_rerunfailures.py: 37 tests with warnings
/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/compat.py:333: PytestDeprecationWarning: The TerminalReporter.writer attribute is deprecated, use TerminalReporter._tw instead at your own risk.
See https://docs.pytest.org/en/latest/deprecations.html#terminalreporter-writer for more information.
return getattr(object, name, default)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
FAILED test_pytest_rerunfailures.py::test_rerun_on_setup_class_with_error_with_reruns
FAILED test_pytest_rerunfailures.py::test_rerun_on_class_scope_fixture_with_error_with_reruns
FAILED test_pytest_rerunfailures.py::test_rerun_on_module_fixture_with_reruns
FAILED test_pytest_rerunfailures.py::test_rerun_on_session_fixture_with_reruns
================== 4 failed, 33 passed, 37 warnings in 5.96s ===================
builder for '/nix/store/jl4ilf8543n12hap1fknyn87kzcjal4m-python3.7-pytest-rerunfailures-8.0.drv' failed with exit code 1
cannot build derivation '/nix/store/kv39kvh06xpc493gir9gvfrq78s13s66-xonsh-0.9.18.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kv39kvh06xpc493gir9gvfrq78s13s66-xonsh-0.9.18.drv' failed

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-linux"`
- host os: `Linux 5.4.46, NixOS, 20.03.2157.db31e48c5c8 (Markhor)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.6`
- channels(root): `"nixos-20.03.2157.db31e48c5c8, home-manager-20.03, nixos-hardware, unstable-20.09pre228622.029a5de0839"`
- channels(noor): `""`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xonsh
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90533
