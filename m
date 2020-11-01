From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_systemd: init at 2.2.1
Date: Sun, 01 Nov 2020 14:58:10 +0000
Message-ID: <102271.c720101420@nixpkgs.nixlore.dev>
In-Reply-To: <102271@nixpkgs.nixlore.dev>
References: <102271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102271#issuecomment-720101420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102271` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- check_systemd
```
Sourcing python-recompile-bytecode-hook.sh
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
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/2ikr7cs0nzf2jp454lgzfy8syyp64cin-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_scripts
creating build
creating build/scripts-3.8
copying and adjusting check_systemd.py -> build/scripts-3.8
changing mode of build/scripts-3.8/check_systemd.py from 644 to 755
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_egg_info
running egg_info
creating check_systemd.egg-info
writing check_systemd.egg-info/PKG-INFO
writing dependency_links to check_systemd.egg-info/dependency_links.txt
writing entry points to check_systemd.egg-info/entry_points.txt
writing requirements to check_systemd.egg-info/requires.txt
writing top-level names to check_systemd.egg-info/top_level.txt
writing manifest file 'check_systemd.egg-info/SOURCES.txt'
reading manifest file 'check_systemd.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'systemd_source_code'
writing manifest file 'check_systemd.egg-info/SOURCES.txt'
Copying check_systemd.egg-info to build/bdist.macosx-10.6-x86_64/wheel/check_systemd-2.2.1-py3.8.egg-info
running install_scripts
creating build/bdist.macosx-10.6-x86_64/wheel/check_systemd-2.2.1.data
creating build/bdist.macosx-10.6-x86_64/wheel/check_systemd-2.2.1.data/scripts
copying build/scripts-3.8/check_systemd.py -> build/bdist.macosx-10.6-x86_64/wheel/check_systemd-2.2.1.data/scripts
changing mode of build/bdist.macosx-10.6-x86_64/wheel/check_systemd-2.2.1.data/scripts/check_systemd.py to 755
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.macosx-10.6-x86_64/wheel/check_systemd-2.2.1.dist-info/WHEEL
creating 'dist/check_systemd-2.2.1-py3-none-any.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding 'check_systemd-2.2.1.data/scripts/check_systemd.py'
adding 'check_systemd-2.2.1.dist-info/LICENSE'
adding 'check_systemd-2.2.1.dist-info/METADATA'
adding 'check_systemd-2.2.1.dist-info/WHEEL'
adding 'check_systemd-2.2.1.dist-info/entry_points.txt'
adding 'check_systemd-2.2.1.dist-info/top_level.txt'
adding 'check_systemd-2.2.1.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-check_systemd-2.2.1.drv-0/source/dist /private/tmp/nix-build-check_systemd-2.2.1.drv-0/source
Processing ./check_systemd-2.2.1-py3-none-any.whl
Requirement already satisfied: nagiosplugin>=1.2 in /nix/store/w0lis62rpv0bp2dfncgg549yl1hk101d-python3.8-nagiosplugin-1.3.2/lib/python3.8/site-packages (from check-systemd==2.2.1) (1.3.2)
Installing collected packages: check-systemd
[33m  WARNING: The script check_systemd is installed in '/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.[0m
Successfully installed check-systemd-2.2.1
/private/tmp/nix-build-check_systemd-2.2.1.drv-0/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/1h9ivag16gyysxjgfwq5dfk8w6g246g7-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/lib  /nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin 
patching script interpreter paths in /nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1
Rewriting #!/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/bin/python3.8 to #!/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6
wrapping `/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-check_systemd-2.2.1.drv-0/source
[1mcollecting ... [0m[1m
collected 41 items                                                             [0m

test/test_doc.py [32m.[0m[32m                                                       [  2%][0m
test/test_mock.py [33ms[0m[32m                                                      [  4%][0m
test/test_subprocess.py [31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31m                [ 85%][0m
test/test_unit.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                 [100%][0m

=================================== FAILURES ===================================
[31m[1m________________________________ TestOk.test_ok ________________________________[0m

self = <test_subprocess.TestOk testMethod=test_ok>

    def test_ok(self):
        with AddBin('bin/ok'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd'],
                encoding='utf-8',
                stdout=subprocess.PIPE,
            )
        self.assertEqual(process.returncode, 0)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD OK - all '
            '| count_units=386 startup_time=12.154;60;120 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD OK - all | 'units_d   Samsu'=9 '[215 chars]=9\n" != 'SYSTEMD OK - all | count_units=386 start[89 chars]11\n'[0m
[1m[31mE       - SYSTEMD OK - all | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 startup_time=12.154;60;120 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + SYSTEMD OK - all | count_units=386 startup_time=12.154;60;120 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:34: AssertionError
[31m[1m____________________________ TestOk.test_ok_verbose ____________________________[0m

self = <test_subprocess.TestOk testMethod=test_ok_verbose>

    def test_ok_verbose(self):
        with AddBin('bin/ok'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd', '--verbose'],
                encoding='utf-8',
                stdout=subprocess.PIPE,
            )
        self.assertEqual(process.returncode, 0)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD OK - all\n'
            'ok: all\n'
            'ok: startup_time is 12.15\n'
            '| count_units=386 startup_time=12.154;60;120 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD OK - all\nok: all\nok: startup_t[252 chars]=9\n" != 'SYSTEMD OK - all\nok: all\nok: startup_t[126 chars]11\n'[0m
[1m[31mE         SYSTEMD OK - all[0m
[1m[31mE         ok: all[0m
[1m[31mE         ok: startup_time is 12.15[0m
[1m[31mE       - | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 startup_time=12.154;60;120 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + | count_units=386 startup_time=12.154;60;120 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:49: AssertionError
[31m[1m_________________________ TestCli.test_option_critical _________________________[0m

self = <test_subprocess.TestCli testMethod=test_option_critical>

    def test_option_critical(self):
        with AddBin('bin/ok'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd', '-c', '1'],
                encoding='utf-8',
                stdout=subprocess.PIPE
            )
        self.assertEqual(process.returncode, 2)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD CRITICAL - startup_time is 12.15 (outside range 0:1) '
            '| count_units=386 startup_time=12.154;60;1 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD CRITICAL - startup_time is 12.15[257 chars]=9\n" != 'SYSTEMD CRITICAL - startup_time is 12.15[131 chars]11\n'[0m
[1m[31mE       - SYSTEMD CRITICAL - startup_time is 12.15 (outside range 0:1) | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 startup_time=12.154;60;1 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + SYSTEMD CRITICAL - startup_time is 12.15 (outside range 0:1) | count_units=386 startup_time=12.154;60;1 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:155: AssertionError
[31m[1m___________________ TestCli.test_option_no_startup_time_long ___________________[0m

self = <test_subprocess.TestCli testMethod=test_option_no_startup_time_long>

    def test_option_no_startup_time_long(self):
        with AddBin('bin/ok'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd', '-c', '1', '--no-startup-time'],
                encoding='utf-8',
                stdout=subprocess.PIPE
            )
        self.assertEqual(process.returncode, 0)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD OK - all | '
            'count_units=386 startup_time=12.154 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD OK - all | 'units_d   Samsu'=9 '[208 chars]=9\n" != 'SYSTEMD OK - all | count_units=386 start[82 chars]11\n'[0m
[1m[31mE       - SYSTEMD OK - all | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 startup_time=12.154 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + SYSTEMD OK - all | count_units=386 startup_time=12.154 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:185: AssertionError
[31m[1m_________________________ TestCli.test_option_warning __________________________[0m

self = <test_subprocess.TestCli testMethod=test_option_warning>

    def test_option_warning(self):
        with AddBin('bin/ok'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd', '-w', '2'],
                encoding='utf-8',
                stdout=subprocess.PIPE
            )
        self.assertEqual(process.returncode, 1)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD WARNING - startup_time is 12.15 (outside range 0:2) '
            '| count_units=386 startup_time=12.154;2;120 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD WARNING - startup_time is 12.15 [257 chars]=9\n" != 'SYSTEMD WARNING - startup_time is 12.15 [131 chars]11\n'[0m
[1m[31mE       - SYSTEMD WARNING - startup_time is 12.15 (outside range 0:2) | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 startup_time=12.154;2;120 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + SYSTEMD WARNING - startup_time is 12.15 (outside range 0:2) | count_units=386 startup_time=12.154;2;120 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:170: AssertionError
[31m[1m________________ TestBootupNotFinished.test_bootup_not_finished ________________[0m

self = <test_subprocess.TestBootupNotFinished testMethod=test_bootup_not_finished>

    def test_bootup_not_finished(self):
        with AddBin('bin/bootup_not_finished'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd'],
                encoding='utf-8',
                stdout=subprocess.PIPE,
            )
        self.assertEqual(process.returncode, 0)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD OK - all '
            '| count_units=386 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD OK - all | 'units_d   Samsu'=9 '[188 chars]=9\n" != 'SYSTEMD OK - all | count_units=386 units[62 chars]11\n'[0m
[1m[31mE       - SYSTEMD OK - all | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + SYSTEMD OK - all | count_units=386 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:344: AssertionError
[31m[1m____________ TestBootupNotFinished.test_bootup_not_finished_verbose ____________[0m

self = <test_subprocess.TestBootupNotFinished testMethod=test_bootup_not_finished_verbose>

    def test_bootup_not_finished_verbose(self):
        with AddBin('bin/bootup_not_finished'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd', '--verbose'],
                encoding='utf-8',
                stdout=subprocess.PIPE,
            )
        self.assertEqual(process.returncode, 0)
>       self.assertEqual(
            process.stdout,
            'SYSTEMD OK - all\n'
            'ok: all\n'
            '| count_units=386 units_activating=0 '
            'units_active=275 units_failed=0 units_inactive=111\n'
        )
[1m[31mE       AssertionError: "SYSTEMD OK - all\nok: all\n| 'units_d   [198 chars]=9\n" != 'SYSTEMD OK - all\nok: all\n| count_units[72 chars]11\n'[0m
[1m[31mE         SYSTEMD OK - all[0m
[1m[31mE         ok: all[0m
[1m[31mE       - | 'units_d   Samsu'=9 'units_gged   Sa'=1 'units_ive   act'=1 'units_ive   plu'=3 count_units=386 units_activating=0 units_active=246 units_exited=1 units_failed=0 units_inactive=111 units_plugge=5 units_plugged=9[0m
[1m[31mE       + | count_units=386 units_activating=0 units_active=275 units_failed=0 units_inactive=111[0m

[1m[31mtest/test_subprocess.py[0m:359: AssertionError
[31m[1m_______________________ TestVersion246.test_version_246 ________________________[0m

self = <test_subprocess.TestVersion246 testMethod=test_version_246>

    def test_version_246(self):
        with AddBin('bin/version_246'):
            process = subprocess.run(
                ['/nix/store/4mdkszlqy9w4r0591azs00maxdkypx97-check_systemd-2.2.1/bin/check_systemd'],
                encoding='utf-8',
                stdout=subprocess.PIPE,
            )
        self.assertEqual(process.returncode, 2)
    
>       self.assertEqual(
            process.stdout,
            'SYSTEMD CRITICAL - nm-wait-online.service: failed | '
            'count_units=339 startup_time=12.154;60;120 units_activating=0 '
            'units_active=263 units_failed=1 units_inactive=75\n'
        )
[1m[31mE       AssertionError: "SYSTEMD CRITICAL - nm-wait-online.servic[418 chars]11\n" != 'SYSTEMD CRITICAL - nm-wait-online.servic[121 chars]75\n'[0m
[1m[31mE       - SYSTEMD CRITICAL - nm-wait-online.service: failed | 'units_/dev/dis'=3 'units_ctive dea'=3 'units_d   /dev/'=3 'units_d   HITAC'=7 'units_d   TOSHI'=4 'units_gged   /d'=7 'units_gged   HI'=2 'units_gged   TO'=2 'units_ive   act'=4 'units_ive   plu'=18 'units_y-id/lvm-'=2 count_units=339 startup_time=12.154;60;120 units_723232A7A=1 units_File=1 units_activating=0 units_active=190 units_block=3 units_failed=1 units_inactive=69 units_plugge=8 units_plugged=11[0m
[1m[31mE       + SYSTEMD CRITICAL - nm-wait-online.service: failed | count_units=339 startup_time=12.154;60;120 units_activating=0 units_active=263 units_failed=1 units_inactive=75[0m

[1m[31mtest/test_subprocess.py[0m:487: AssertionError
=========================== short test summary info ============================
FAILED test/test_subprocess.py::TestOk::test_ok - AssertionError: "SYSTEMD OK...
FAILED test/test_subprocess.py::TestOk::test_ok_verbose - AssertionError: "SY...
FAILED test/test_subprocess.py::TestCli::test_option_critical - AssertionErro...
FAILED test/test_subprocess.py::TestCli::test_option_no_startup_time_long - A...
FAILED test/test_subprocess.py::TestCli::test_option_warning - AssertionError...
FAILED test/test_subprocess.py::TestBootupNotFinished::test_bootup_not_finished
FAILED test/test_subprocess.py::TestBootupNotFinished::test_bootup_not_finished_verbose
FAILED test/test_subprocess.py::TestVersion246::test_version_246 - AssertionE...
[31m=================== [31m[1m8 failed[0m, [32m32 passed[0m, [33m1 skipped[0m[31m in 5.83s[0m[31m ====================[0m
```
