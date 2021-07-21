From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Wed, 21 Jul 2021 13:22:44 +0000
Message-ID: <130785.c884186260@nixpkgs.nixlore.dev>
In-Reply-To: <130785@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#issuecomment-884186260
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-info output:
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(toonn): `"darwin, home-manager, nixpkgs-21.11pre302630.bfef28861df"`
 - nixpkgs: `/Users/toonn/.nix-defexpr/channels/nixpkgs`
```
  Full build log:
```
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
unpacking source archive /nix/store/fxhjd6zzxk47b9ki83rwnjsdl3g6d8yk-black-21.6b0.tar.gz
source root is black-21.6b0
setting SOURCE_DATE_EPOCH to timestamp 1623364022 of file black-21.6b0/src/black.egg-info/SOURCES.txt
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
running build_py
creating build
creating build/lib
copying src/_black_version.py -> build/lib
creating build/lib/blackd
copying src/blackd/__init__.py -> build/lib/blackd
creating build/lib/black
copying src/black/__init__.py -> build/lib/black
copying src/black/__main__.py -> build/lib/black
copying src/black/brackets.py -> build/lib/black
copying src/black/cache.py -> build/lib/black
copying src/black/comments.py -> build/lib/black
copying src/black/concurrency.py -> build/lib/black
copying src/black/const.py -> build/lib/black
copying src/black/debug.py -> build/lib/black
copying src/black/files.py -> build/lib/black
copying src/black/linegen.py -> build/lib/black
copying src/black/lines.py -> build/lib/black
copying src/black/mode.py -> build/lib/black
copying src/black/nodes.py -> build/lib/black
copying src/black/numerics.py -> build/lib/black
copying src/black/output.py -> build/lib/black
copying src/black/parsing.py -> build/lib/black
copying src/black/report.py -> build/lib/black
copying src/black/rusty.py -> build/lib/black
copying src/black/strings.py -> build/lib/black
copying src/black/trans.py -> build/lib/black
creating build/lib/blib2to3
copying src/blib2to3/__init__.py -> build/lib/blib2to3
copying src/blib2to3/pygram.py -> build/lib/blib2to3
copying src/blib2to3/pytree.py -> build/lib/blib2to3
creating build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/__init__.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/conv.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/driver.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/grammar.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/literals.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/parse.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/pgen.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/token.py -> build/lib/blib2to3/pgen2
copying src/blib2to3/pgen2/tokenize.py -> build/lib/blib2to3/pgen2
package init file 'src/black_primer/__init__.py' not found (or not a regular file)
creating build/lib/black_primer
copying src/black_primer/cli.py -> build/lib/black_primer
copying src/black_primer/lib.py -> build/lib/black_primer
copying src/black/py.typed -> build/lib/black
copying src/blib2to3/Grammar.txt -> build/lib/blib2to3
copying src/blib2to3/PatternGrammar.txt -> build/lib/blib2to3
copying src/black_primer/primer.json -> build/lib/black_primer
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
copying build/lib/_black_version.py -> build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/__main__.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/brackets.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/cache.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/comments.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/concurrency.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/const.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/debug.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/files.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/linegen.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/lines.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/mode.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/nodes.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/numerics.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/output.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/parsing.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/py.typed -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/report.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/rusty.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/strings.py -> build/bdist.macosx-10.6-x86_64/wheel/black
copying build/lib/black/trans.py -> build/bdist.macosx-10.6-x86_64/wheel/black
creating build/bdist.macosx-10.6-x86_64/wheel/black_primer
copying build/lib/black_primer/cli.py -> build/bdist.macosx-10.6-x86_64/wheel/black_primer
copying build/lib/black_primer/lib.py -> build/bdist.macosx-10.6-x86_64/wheel/black_primer
copying build/lib/black_primer/primer.json -> build/bdist.macosx-10.6-x86_64/wheel/black_primer
creating build/bdist.macosx-10.6-x86_64/wheel/blackd
copying build/lib/blackd/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/blackd
creating build/bdist.macosx-10.6-x86_64/wheel/blib2to3
copying build/lib/blib2to3/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3
copying build/lib/blib2to3/Grammar.txt -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3
copying build/lib/blib2to3/PatternGrammar.txt -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3
creating build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/conv.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/driver.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/grammar.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/literals.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/parse.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/pgen.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/token.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pgen2/tokenize.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3/pgen2
copying build/lib/blib2to3/pygram.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3
copying build/lib/blib2to3/pytree.py -> build/bdist.macosx-10.6-x86_64/wheel/blib2to3
running install_egg_info
running egg_info
writing src/black.egg-info/PKG-INFO
writing dependency_links to src/black.egg-info/dependency_links.txt
writing entry points to src/black.egg-info/entry_points.txt
writing requirements to src/black.egg-info/requires.txt
writing top-level names to src/black.egg-info/top_level.txt
reading manifest file 'src/black.egg-info/SOURCES.txt'
writing manifest file 'src/black.egg-info/SOURCES.txt'
Copying src/black.egg-info to build/bdist.macosx-10.6-x86_64/wheel/black-21.6b0-py3.8.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
adding license file "AUTHORS.md" (matched pattern "AUTHORS*")
creating build/bdist.macosx-10.6-x86_64/wheel/black-21.6b0.dist-info/WHEEL
creating 'dist/black-21.6b0-py3-none-any.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding '_black_version.py'
adding 'black/__init__.py'
adding 'black/__main__.py'
adding 'black/brackets.py'
adding 'black/cache.py'
adding 'black/comments.py'
adding 'black/concurrency.py'
adding 'black/const.py'
adding 'black/debug.py'
adding 'black/files.py'
adding 'black/linegen.py'
adding 'black/lines.py'
adding 'black/mode.py'
adding 'black/nodes.py'
adding 'black/numerics.py'
adding 'black/output.py'
adding 'black/parsing.py'
adding 'black/py.typed'
adding 'black/report.py'
adding 'black/rusty.py'
adding 'black/strings.py'
adding 'black/trans.py'
adding 'black_primer/cli.py'
adding 'black_primer/lib.py'
adding 'black_primer/primer.json'
adding 'blackd/__init__.py'
adding 'blib2to3/Grammar.txt'
adding 'blib2to3/PatternGrammar.txt'
adding 'blib2to3/__init__.py'
adding 'blib2to3/pygram.py'
adding 'blib2to3/pytree.py'
adding 'blib2to3/pgen2/__init__.py'
adding 'blib2to3/pgen2/conv.py'
adding 'blib2to3/pgen2/driver.py'
adding 'blib2to3/pgen2/grammar.py'
adding 'blib2to3/pgen2/literals.py'
adding 'blib2to3/pgen2/parse.py'
adding 'blib2to3/pgen2/pgen.py'
adding 'blib2to3/pgen2/token.py'
adding 'blib2to3/pgen2/tokenize.py'
adding 'black-21.6b0.dist-info/AUTHORS.md'
adding 'black-21.6b0.dist-info/LICENSE'
adding 'black-21.6b0.dist-info/METADATA'
adding 'black-21.6b0.dist-info/WHEEL'
adding 'black-21.6b0.dist-info/entry_points.txt'
adding 'black-21.6b0.dist-info/top_level.txt'
adding 'black-21.6b0.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-black-21.6b0.drv-0/black-21.6b0/dist /private/tmp/nix-build-python3.8-black-21.6b0.drv-0/black-21.6b0
Processing ./black-21.6b0-py3-none-any.whl
Requirement already satisfied: pathspec<1,>=0.8.1 in /nix/store/l25gav1xfz8k4yqvahgch2s70p9913dm-python3.8-pathspec-0.8.1/lib/python3.8/site-packages (from black==21.6b0) (0.8.1)
Requirement already satisfied: click>=7.1.2 in /nix/store/lmbpng8qjgyric5pb5f1sbzc0ryw05zz-python3.8-click-8.0.1/lib/python3.8/site-packages (from black==21.6b0) (8.0.1)
Requirement already satisfied: appdirs in /nix/store/pajvbqqxkn7l2asszgm6rcy4d4zw0vhb-python3.8-appdirs-1.4.4/lib/python3.8/site-packages (from black==21.6b0) (1.4.4)
Requirement already satisfied: mypy-extensions>=0.4.3 in /nix/store/kz8vxwk8mzd4crkwvwnpxfls72c74f69-python3.8-mypy-extensions-0.4.3/lib/python3.8/site-packages (from black==21.6b0) (0.4.3)
Requirement already satisfied: regex>=2020.1.8 in /nix/store/c48zcc4abp6pyfi1rmk0ibzbp1hn3jq3-python3.8-regex-2021.4.4/lib/python3.8/site-packages (from black==21.6b0) (2021.4.4)
Requirement already satisfied: toml>=0.10.1 in /nix/store/4mgvayxsn04lwqpdaskxds00ajay2k2j-python3.8-toml-0.10.2/lib/python3.8/site-packages (from black==21.6b0) (0.10.2)
Installing collected packages: black
Successfully installed black-21.6b0
/private/tmp/nix-build-python3.8-black-21.6b0.drv-0/black-21.6b0
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/5kl82zvp0aacfvp4i00i93mlpd84xily-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xl0d866iqp2gsm5cfa0hffh47x93zi32-python3.8-black-21.6b0/lib  /nix/store/xl0d866iqp2gsm5cfa0hffh47x93zi32-python3.8-black-21.6b0/bin 
patching script interpreter paths in /nix/store/xl0d866iqp2gsm5cfa0hffh47x93zi32-python3.8-black-21.6b0
Rewriting #!/nix/store/6pdp40i6fadiyvfr6j8qs0l5z8wj39wn-python3-3.8.9/bin/python3.8 to #!/nix/store/6pdp40i6fadiyvfr6j8qs0l5z8wj39wn-python3-3.8.9
wrapping `/nix/store/xl0d866iqp2gsm5cfa0hffh47x93zi32-python3.8-black-21.6b0/bin/black'...
Rewriting #!/nix/store/6pdp40i6fadiyvfr6j8qs0l5z8wj39wn-python3-3.8.9/bin/python3.8 to #!/nix/store/6pdp40i6fadiyvfr6j8qs0l5z8wj39wn-python3-3.8.9
wrapping `/nix/store/xl0d866iqp2gsm5cfa0hffh47x93zi32-python3.8-black-21.6b0/bin/black-primer'...
Rewriting #!/nix/store/6pdp40i6fadiyvfr6j8qs0l5z8wj39wn-python3-3.8.9/bin/python3.8 to #!/nix/store/6pdp40i6fadiyvfr6j8qs0l5z8wj39wn-python3-3.8.9
wrapping `/nix/store/xl0d866iqp2gsm5cfa0hffh47x93zi32-python3.8-black-21.6b0/bin/blackd'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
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
============================= test session starts ==============================
platform darwin -- Python 3.8.9, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-black-21.6b0.drv-0/black-21.6b0, configfile: pyproject.toml
collecting ... 
collecting 0 items                                                             
collecting 115 items                                                           
collecting 115 items                                                           
collected 222 items / 3 deselected / 219 selected                              

tests/test_black.py ...F................................................ [ 23%]
..........................s................s..F....x.x.x.....            [ 51%]
tests/test_blackd.py .............                                       [ 57%]
tests/test_format.py ................................................... [ 80%]
...................................                                      [ 96%]
tests/test_primer.py .......                                             [100%]

=================================== FAILURES ===================================
____________________ BlackTestCase.test_bpo_2142_workaround ____________________

self = <tests.test_black.BlackTestCase testMethod=test_bpo_2142_workaround>

    def test_bpo_2142_workaround(self) -> None:
    
        # https://bugs.python.org/issue2142
    
        source, _ = read_data("missing_final_newline.py")
        # read_data adds a trailing newline
        source = source.rstrip()
        expected, _ = read_data("missing_final_newline.diff")
        tmp_file = Path(black.dump_to_file(source, ensure_final_newline=False))
        diff_header = re.compile(
            rf"{re.escape(str(tmp_file))}\t\d\d\d\d-\d\d-\d\d "
            r"\d\d:\d\d:\d\d\.\d\d\d\d\d\d \+\d\d\d\d"
        )
        try:
            result = BlackRunner().invoke(black.main, ["--diff", str(tmp_file)])
            self.assertEqual(result.exit_code, 0)
        finally:
            os.unlink(tmp_file)
        actual = result.output
        actual = diff_header.sub(DETERMINISTIC_HEADER, actual)
>       self.assertEqual(actual, expected)
E       AssertionError: '--- /tmp/blk_pk88yile.log\t2021-07-21 13:20:1[279 chars]er\n' != '--- [Deterministic header]\n+++ [Deterministi[253 chars]er\n'
E       - --- /tmp/blk_pk88yile.log	2021-07-21 13:20:19 +0000
E       + --- [Deterministic header]
E         +++ [Deterministic header]
E         @@ -1,3 +1,3 @@
E          # A comment-only file, with no final EOL character
E          # This triggers https://bugs.python.org/issue2142
E         -# This is the line without the EOL character
E         \ No newline at end of file
E         +# This is the line without the EOL character

tests/test_black.py:2063: AssertionError
_________________ BlackTestCase.test_skip_magic_trailing_comma _________________

self = <tests.test_black.BlackTestCase testMethod=test_skip_magic_trailing_comma>

    def test_skip_magic_trailing_comma(self) -> None:
        source, _ = read_data("expression.py")
        expected, _ = read_data("expression_skip_magic_trailing_comma.diff")
        tmp_file = Path(black.dump_to_file(source))
        diff_header = re.compile(
            rf"{re.escape(str(tmp_file))}\t\d\d\d\d-\d\d-\d\d "
            r"\d\d:\d\d:\d\d\.\d\d\d\d\d\d \+\d\d\d\d"
        )
        try:
            result = BlackRunner().invoke(black.main, ["-C", "--diff", str(tmp_file)])
            self.assertEqual(result.exit_code, 0)
        finally:
            os.unlink(tmp_file)
        actual = result.output
        actual = diff_header.sub(DETERMINISTIC_HEADER, actual)
        actual = actual.rstrip() + "\n"  # the diff output has a trailing space
        if expected != actual:
            dump = black.dump_to_file(actual)
            msg = (
                "Expected diff isn't equal to the actual. If you made changes to"
                " expression.py and this is an anticipated difference, overwrite"
                f" tests/data/expression_skip_magic_trailing_comma.diff with {dump}"
            )
>           self.assertEqual(expected, actual, msg)
E           AssertionError: '--- [Deterministic header]\n+++ [Deterministi[15605 chars]ER\n' != '--- /tmp/blk_6_nxk0iq.log\t2021-07-21 13:20:4[15631 chars]ER\n'
E           - --- [Deterministic header]
E           + --- /tmp/blk_6_nxk0iq.log	2021-07-21 13:20:41 +0000
E             +++ [Deterministic header]
E             @@ -1,8 +1,8 @@
E              ...
E             -'some_string'
E             -b'\\xa3'
E             +"some_string"
E             +b"\\xa3"
E              Name
E              None
E              True
E              False
E              1
E             @@ -29,63 +29,84 @@
E              ~great
E              +value
E              -1
E              ~int and not v1 ^ 123 + v2 | True
E              (~int) and (not ((v1 ^ (123 + v2)) | True))
E             -+really ** -confusing ** ~operator ** -precedence
E             -flags & ~ select.EPOLLIN and waiters.write_task is not None
E             ++(really ** -(confusing ** ~(operator ** -precedence)))
E             +flags & ~select.EPOLLIN and waiters.write_task is not None
E              lambda arg: None
E              lambda a=True: a
E              lambda a, b, c=True: a
E             -lambda a, b, c=True, *, d=(1 << v2), e='str': a
E             -lambda a, b, c=True, *vararg, d=(v1 << 2), e='str', **kwargs: a + b
E             +lambda a, b, c=True, *, d=(1 << v2), e="str": a
E             +lambda a, b, c=True, *vararg, d=(v1 << 2), e="str", **kwargs: a + b
E              manylambdas = lambda x=lambda y=lambda z=1: z: y(): x()
E             -foo = (lambda port_id, ignore_missing: {"port1": port1_resource, "port2": port2_resource}[port_id])
E             +foo = lambda port_id, ignore_missing: {
E             +    "port1": port1_resource,
E             +    "port2": port2_resource,
E             +}[port_id]
E              1 if True else 2
E              str or None if True else str or bytes or None
E              (str or None) if True else (str or bytes or None)
E              str or None if (1 if True else 2) else str or bytes or None
E              (str or None) if (1 if True else 2) else (str or bytes or None)
E             -((super_long_variable_name or None) if (1 if super_long_test_name else 2) else (str or bytes or None))
E             -{'2.7': dead, '3.7': (long_live or die_hard)}
E             -{'2.7': dead, '3.7': (long_live or die_hard), **{'3.6': verygood}}
E             +(
E             +    (super_long_variable_name or None)
E             +    if (1 if super_long_test_name else 2)
E             +    else (str or bytes or None)
E             +)
E             +{"2.7": dead, "3.7": (long_live or die_hard)}
E             +{"2.7": dead, "3.7": (long_live or die_hard), **{"3.6": verygood}}
E              {**a, **b, **c}
E             -{'2.7', '3.6', '3.7', '3.8', '3.9', ('4.0' if gilectomy else '3.10')}
E             -({'a': 'b'}, (True or False), (+value), 'string', b'bytes') or None
E             +{"2.7", "3.6", "3.7", "3.8", "3.9", ("4.0" if gilectomy else "3.10")}
E             +({"a": "b"}, (True or False), (+value), "string", b"bytes") or None
E              ()
E              (1,)
E              (1, 2)
E              (1, 2, 3)
E              []
E              [1, 2, 3, 4, 5, 6, 7, 8, 9, (10 or A), (11 or B), (12 or C)]
E             -[1, 2, 3,]
E             +[1, 2, 3]
E              [*a]
E              [*range(10)]
E             -[*a, 4, 5,]
E             -[4, *a, 5,]
E             -[this_is_a_very_long_variable_which_will_force_a_delimiter_split, element, another, *more]
E             +[*a, 4, 5]
E             +[4, *a, 5]
E             +[
E             +    this_is_a_very_long_variable_which_will_force_a_delimiter_split,
E             +    element,
E             +    another,
E             +    *more,
E             +]
E              {i for i in (1, 2, 3)}
E              {(i ** 2) for i in (1, 2, 3)}
E             -{(i ** 2) for i, _ in ((1, 'a'), (2, 'b'), (3, 'c'))}
E             +{(i ** 2) for i, _ in ((1, "a"), (2, "b"), (3, "c"))}
E              {((i ** 2) + j) for i in (1, 2, 3) for j in (1, 2, 3)}
E              [i for i in (1, 2, 3)]
E              [(i ** 2) for i in (1, 2, 3)]
E             -[(i ** 2) for i, _ in ((1, 'a'), (2, 'b'), (3, 'c'))]
E             +[(i ** 2) for i, _ in ((1, "a"), (2, "b"), (3, "c"))]
E              [((i ** 2) + j) for i in (1, 2, 3) for j in (1, 2, 3)]
E              {i: 0 for i in (1, 2, 3)}
E             -{i: j for i, j in ((1, 'a'), (2, 'b'), (3, 'c'))}
E             +{i: j for i, j in ((1, "a"), (2, "b"), (3, "c"))}
E              {a: b * 2 for a, b in dictionary.items()}
E              {a: b * -2 for a, b in dictionary.items()}
E             -{k: v for k, v in this_is_a_very_long_variable_which_will_cause_a_trailing_comma_which_breaks_the_comprehension}
E             +{
E             +    k: v
E             +    for k, v in this_is_a_very_long_variable_which_will_cause_a_trailing_comma_which_breaks_the_comprehension
E             +}
E              Python3 > Python2 > COBOL
E              Life is Life
E              call()
E              call(arg)
E             -call(kwarg='hey')
E             -call(arg, kwarg='hey')
E             -call(arg, another, kwarg='hey', **kwargs)
E             -call(this_is_a_very_long_variable_which_will_force_a_delimiter_split, arg, another, kwarg='hey', **kwargs)  # note: no trailing comma pre-3.6
E             +call(kwarg="hey")
E             +call(arg, kwarg="hey")
E             +call(arg, another, kwarg="hey", **kwargs)
E             +call(
E             +    this_is_a_very_long_variable_which_will_force_a_delimiter_split,
E             +    arg,
E             +    another,
E             +    kwarg="hey",
E             +    **kwargs
E             +)  # note: no trailing comma pre-3.6
E              call(*gidgets[:2])
E              call(a, *gidgets[:2])
E              call(**self.screen_kwargs)
E              call(b, **self.screen_kwargs)
E              lukasz.langa.pl
E             @@ -94,26 +115,24 @@
E              1.0 .real
E              ....__class__
E              list[str]
E              dict[str, int]
E              tuple[str, ...]
E             -tuple[
E             -    str, int, float, dict[str, int]
E             -]
E             +tuple[str, int, float, dict[str, int]]
E              tuple[str, int, float, dict[str, int],]
E              very_long_variable_name_filters: t.List[
E                  t.Tuple[str, t.Union[str, t.List[t.Optional[str]]]],
E              ]
E              xxxx_xxxxx_xxxx_xxx: Callable[..., List[SomeClass]] = classmethod(  # type: ignore
E                  sync(async_xxxx_xxx_xxxx_xxxxx_xxxx_xxx.__func__)
E              )
E              xxxx_xxx_xxxx_xxxxx_xxxx_xxx: Callable[..., List[SomeClass]] = classmethod(  # type: ignore
E                  sync(async_xxxx_xxx_xxxx_xxxxx_xxxx_xxx.__func__)
E              )
E             -xxxx_xxx_xxxx_xxxxx_xxxx_xxx: Callable[
E             -    ..., List[SomeClass]
E             -] = classmethod(sync(async_xxxx_xxx_xxxx_xxxxx_xxxx_xxx.__func__))  # type: ignore
E             +xxxx_xxx_xxxx_xxxxx_xxxx_xxx: Callable[..., List[SomeClass]] = classmethod(
E             +    sync(async_xxxx_xxx_xxxx_xxxxx_xxxx_xxx.__func__)
E             +)  # type: ignore
E              slice[0]
E              slice[0:1]
E              slice[0:1:2]
E              slice[:]
E              slice[:-1]
E             @@ -137,118 +156,197 @@
E              numpy[-(c + 1) :, d]
E              numpy[:, l[-2]]
E              numpy[:, ::-1]
E              numpy[np.newaxis, :]
E              (str or None) if (sys.version_info[0] > (3,)) else (str or bytes or None)
E             -{'2.7': dead, '3.7': long_live or die_hard}
E             -{'2.7', '3.6', '3.7', '3.8', '3.9', '4.0' if gilectomy else '3.10'}
E             +{"2.7": dead, "3.7": long_live or die_hard}
E             +{"2.7", "3.6", "3.7", "3.8", "3.9", "4.0" if gilectomy else "3.10"}
E              [1, 2, 3, 4, 5, 6, 7, 8, 9, 10 or A, 11 or B, 12 or C]
E              (SomeName)
E              SomeName
E              (Good, Bad, Ugly)
E              (i for i in (1, 2, 3))
E              ((i ** 2) for i in (1, 2, 3))
E             -((i ** 2) for i, _ in ((1, 'a'), (2, 'b'), (3, 'c')))
E             +((i ** 2) for i, _ in ((1, "a"), (2, "b"), (3, "c")))
E              (((i ** 2) + j) for i in (1, 2, 3) for j in (1, 2, 3))
E              (*starred,)
E             -{"id": "1","type": "type","started_at": now(),"ended_at": now() + timedelta(days=10),"priority": 1,"import_session_id": 1,**kwargs}
E             +{
E             +    "id": "1",
E             +    "type": "type",
E             +    "started_at": now(),
E             +    "ended_at": now() + timedelta(days=10),
E             +    "priority": 1,
E             +    "import_session_id": 1,
E             +    **kwargs,
E             +}
E              a = (1,)
E             -b = 1,
E             +b = (1,)
E              c = 1
E              d = (1,) + a + (2,)
E              e = (1,).count(1)
E              f = 1, *range(10)
E              g = 1, *"ten"
E             -what_is_up_with_those_new_coord_names = (coord_names + set(vars_to_create)) + set(vars_to_remove)
E             -what_is_up_with_those_new_coord_names = (coord_names | set(vars_to_create)) - set(vars_to_remove)
E             -result = session.query(models.Customer.id).filter(models.Customer.account_id == account_id, models.Customer.email == email_address).order_by(models.Customer.id.asc()).all()
E             -result = session.query(models.Customer.id).filter(models.Customer.account_id == account_id, models.Customer.email == email_address).order_by(models.Customer.id.asc(),).all()
E             +what_is_up_with_those_new_coord_names = (coord_names + set(vars_to_create)) + set(
E             +    vars_to_remove
E             +)
E             +what_is_up_with_those_new_coord_names = (coord_names | set(vars_to_create)) - set(
E             +    vars_to_remove
E             +)
E             +result = (
E             +    session.query(models.Customer.id)
E             +    .filter(
E             +        models.Customer.account_id == account_id, models.Customer.email == email_address
E             +    )
E             +    .order_by(models.Customer.id.asc())
E             +    .all()
E             +)
E             +result = (
E             +    session.query(models.Customer.id)
E             +    .filter(
E             +        models.Customer.account_id == account_id, models.Customer.email == email_address
E             +    )
E             +    .order_by(models.Customer.id.asc())
E             +    .all()
E             +)
E              Ø = set()
E              authors.łukasz.say_thanks()
E              mapping = {
E                  A: 0.25 * (10.0 / 12),
E                  B: 0.1 * (10.0 / 12),
E                  C: 0.1 * (10.0 / 12),
E                  D: 0.1 * (10.0 / 12),
E              }
E              
E             +
E              def gen():
E                  yield from outside_of_generator
E             -    a = (yield)
E             -    b = ((yield))
E             -    c = (((yield)))
E             +    a = yield
E             +    b = yield
E             +    c = yield
E             +
E              
E              async def f():
E                  await some.complicated[0].call(with_args=(True or (1 is not 1)))
E             -print(* [] or [1])
E             +
E             +
E             +print(*[] or [1])
E              print(**{1: 3} if False else {x: x for x in range(3)})
E             -print(* lambda x: x)
E             -assert(not Test),("Short message")
E             -assert this is ComplexTest and not requirements.fit_in_a_single_line(force=False), "Short message"
E             -assert(((parens is TooMany)))
E             -for x, in (1,), (2,), (3,): ...
E             -for y in (): ...
E             -for z in (i for i in (1, 2, 3)): ...
E             -for i in (call()): ...
E             -for j in (1 + (2 + 3)): ...
E             -while(this and that): ...
E             -for addr_family, addr_type, addr_proto, addr_canonname, addr_sockaddr in socket.getaddrinfo('google.com', 'http'):
E             +print(*lambda x: x)
E             +assert not Test, "Short message"
E             +assert this is ComplexTest and not requirements.fit_in_a_single_line(
E             +    force=False
E             +), "Short message"
E             +assert parens is TooMany
E             +for (x,) in (1,), (2,), (3,):
E             +    ...
E             +for y in ():
E             +    ...
E             +for z in (i for i in (1, 2, 3)):
E             +    ...
E             +for i in call():
E             +    ...
E             +for j in 1 + (2 + 3):
E             +    ...
E             +while this and that:
E             +    ...
E             +for (
E             +    addr_family,
E             +    addr_type,
E             +    addr_proto,
E             +    addr_canonname,
E             +    addr_sockaddr,
E             +) in socket.getaddrinfo("google.com", "http"):
E                  pass
E             -a = aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp in qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             -a = aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp not in qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             -a = aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp is qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             -a = aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp is not qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             -if (
E             -    threading.current_thread() != threading.main_thread() and
E             -    threading.current_thread() != threading.main_thread() or
E             -    signal.getsignal(signal.SIGINT) != signal.default_int_handler
E             -):
E             -    return True
E             -if (
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa |
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             -):
E             -    return True
E             -if (
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa &
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             -):
E             -    return True
E             -if (
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa +
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             -):
E             -    return True
E             -if (
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa -
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             -):
E             -    return True
E             -if (
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa *
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             -):
E             -    return True
E             -if (
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa /
E             -    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             -):
E             -    return True
E             -if (
E             -    ~ aaaa.a + aaaa.b - aaaa.c * aaaa.d / aaaa.e | aaaa.f & aaaa.g % aaaa.h ^ aaaa.i << aaaa.k >> aaaa.l ** aaaa.m // aaaa.n
E             -):
E             -    return True
E             -if (
E             -    ~ aaaaaaaa.a + aaaaaaaa.b - aaaaaaaa.c @ aaaaaaaa.d / aaaaaaaa.e | aaaaaaaa.f & aaaaaaaa.g % aaaaaaaa.h ^ aaaaaaaa.i << aaaaaaaa.k >> aaaaaaaa.l ** aaaaaaaa.m // aaaaaaaa.n
E             -):
E             -    return True
E             -if (
E             -    ~ aaaaaaaaaaaaaaaa.a + aaaaaaaaaaaaaaaa.b - aaaaaaaaaaaaaaaa.c * aaaaaaaaaaaaaaaa.d @ aaaaaaaaaaaaaaaa.e | aaaaaaaaaaaaaaaa.f & aaaaaaaaaaaaaaaa.g % aaaaaaaaaaaaaaaa.h ^ aaaaaaaaaaaaaaaa.i << aaaaaaaaaaaaaaaa.k >> aaaaaaaaaaaaaaaa.l ** aaaaaaaaaaaaaaaa.m // aaaaaaaaaaaaaaaa.n
E             -):
E             -    return True
E             -aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa - aaaaaaaaaaaaaaaa * (aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa) / (aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa)
E             +a = (
E             +    aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp
E             +    in qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             +)
E             +a = (
E             +    aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp
E             +    not in qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             +)
E             +a = (
E             +    aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp
E             +    is qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             +)
E             +a = (
E             +    aaaa.bbbb.cccc.dddd.eeee.ffff.gggg.hhhh.iiii.jjjj.kkkk.llll.mmmm.nnnn.oooo.pppp
E             +    is not qqqq.rrrr.ssss.tttt.uuuu.vvvv.xxxx.yyyy.zzzz
E             +)
E             +if (
E             +    threading.current_thread() != threading.main_thread()
E             +    and threading.current_thread() != threading.main_thread()
E             +    or signal.getsignal(signal.SIGINT) != signal.default_int_handler
E             +):
E             +    return True
E             +if (
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +):
E             +    return True
E             +if (
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    & aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +):
E             +    return True
E             +if (
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    + aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +):
E             +    return True
E             +if (
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    - aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +):
E             +    return True
E             +if (
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    * aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +):
E             +    return True
E             +if (
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    / aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +):
E             +    return True
E             +if (
E             +    ~aaaa.a + aaaa.b - aaaa.c * aaaa.d / aaaa.e
E             +    | aaaa.f & aaaa.g % aaaa.h ^ aaaa.i << aaaa.k >> aaaa.l ** aaaa.m // aaaa.n
E             +):
E             +    return True
E             +if (
E             +    ~aaaaaaaa.a + aaaaaaaa.b - aaaaaaaa.c @ aaaaaaaa.d / aaaaaaaa.e
E             +    | aaaaaaaa.f & aaaaaaaa.g % aaaaaaaa.h
E             +    ^ aaaaaaaa.i << aaaaaaaa.k >> aaaaaaaa.l ** aaaaaaaa.m // aaaaaaaa.n
E             +):
E             +    return True
E             +if (
E             +    ~aaaaaaaaaaaaaaaa.a
E             +    + aaaaaaaaaaaaaaaa.b
E             +    - aaaaaaaaaaaaaaaa.c * aaaaaaaaaaaaaaaa.d @ aaaaaaaaaaaaaaaa.e
E             +    | aaaaaaaaaaaaaaaa.f & aaaaaaaaaaaaaaaa.g % aaaaaaaaaaaaaaaa.h
E             +    ^ aaaaaaaaaaaaaaaa.i
E             +    << aaaaaaaaaaaaaaaa.k
E             +    >> aaaaaaaaaaaaaaaa.l ** aaaaaaaaaaaaaaaa.m // aaaaaaaaaaaaaaaa.n
E             +):
E             +    return True
E             +(
E             +    aaaaaaaaaaaaaaaa
E             +    + aaaaaaaaaaaaaaaa
E             +    - aaaaaaaaaaaaaaaa
E             +    * (aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa)
E             +    / (aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa)
E             +)
E              aaaaaaaaaaaaaaaa + aaaaaaaaaaaaaaaa
E             -aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa >> aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa << aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +(
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    >> aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    << aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +)
E              bbbb >> bbbb * bbbb
E             -aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa ^bbbb.a & aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa^aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +(
E             +    aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    ^ bbbb.a & aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +    ^ aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
E             +)
E              last_call()
E              # standalone comment at ENDMARKER
E            : Expected diff isn't equal to the actual. If you made changes to expression.py and this is an anticipated difference, overwrite tests/data/expression_skip_magic_trailing_comma.diff with /tmp/blk_pei_iv7i.log

/private/tmp/nix-build-python3.8-black-21.6b0.drv-0/black-21.6b0/tests/test_black.py:449: AssertionError
=============================== warnings summary ===============================
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
  <unknown>:107: DeprecationWarning: invalid escape sequence \

tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
  <unknown>:111: DeprecationWarning: invalid escape sequence \

tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
  <unknown>:117: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:163: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:167: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:173: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:160: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:164: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:170: DeprecationWarning: invalid escape sequence \

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED tests/test_black.py::BlackTestCase::test_bpo_2142_workaround - Asserti...
FAILED tests/test_black.py::BlackTestCase::test_skip_magic_trailing_comma - A...
= 2 failed, 212 passed, 2 skipped, 3 deselected, 3 xfailed, 12 warnings in 78.45s (0:01:18) =
```
