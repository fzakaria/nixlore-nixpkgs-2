From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mat2 broken latest unstable
Date: Sat, 30 Jul 2022 17:08:20 +0000
Message-ID: <184013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184013
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mat2 (more precisely python3.10-mat2) fails to compile

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs/2a93ea177c3d7700b934bf95adfe00c435f696b8#mat2`

### Additional context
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/23mav5plkjplvb940zx01kkdg5w0mxc2-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/utils/ci/codespell/ignored_words.txt
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/27xgp75ij0zcm5hagx0b11xh3r3d2l1f-paths.patch
patching file dolphin/mat2.desktop
patching file libmat2/exiftool.py
patching file libmat2/video.py
applying patch /nix/store/rb87jjnqrgk7lgai1jwhrgr96fd6087j-executable-name.patch
patching file mat2
Hunk #1 succeeded at 52 (offset 6 lines).
applying patch /nix/store/srslk9cxs0y9z7a4jjcvqwl5prqxlcri-tests.patch
patching file tests/test_climat2.py
Hunk #1 succeeded at 9 (offset -1 lines).
applying patch /nix/store/68kb05vpn30i9cqsf3iywn3w9nryhrwy-fix_poppler.patch
patching file nautilus/mat2.py
applying patch /nix/store/knbbn9i2id1gp7c62riag44wxwkhknj6-bubblewrap-path.patch
patching file libmat2/bubblewrap.py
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
creating build/lib/libmat2
copying libmat2/bubblewrap.py -> build/lib/libmat2
copying libmat2/video.py -> build/lib/libmat2
copying libmat2/exiftool.py -> build/lib/libmat2
copying libmat2/torrent.py -> build/lib/libmat2
copying libmat2/parser_factory.py -> build/lib/libmat2
copying libmat2/office.py -> build/lib/libmat2
copying libmat2/harmless.py -> build/lib/libmat2
copying libmat2/epub.py -> build/lib/libmat2
copying libmat2/audio.py -> build/lib/libmat2
copying libmat2/archive.py -> build/lib/libmat2
copying libmat2/abstract.py -> build/lib/libmat2
copying libmat2/__init__.py -> build/lib/libmat2
copying libmat2/web.py -> build/lib/libmat2
copying libmat2/pdf.py -> build/lib/libmat2
copying libmat2/images.py -> build/lib/libmat2
running build_scripts
creating build/scripts-3.10
copying and adjusting mat2 -> build/scripts-3.10
changing mode of build/scripts-3.10/mat2 from 644 to 755
/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/images.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/pdf.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/web.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/__init__.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/abstract.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/archive.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/audio.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/epub.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/harmless.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/office.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/parser_factory.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/torrent.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/exiftool.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/video.py -> build/bdist.linux-x86_64/wheel/libmat2
copying build/lib/libmat2/bubblewrap.py -> build/bdist.linux-x86_64/wheel/libmat2
running install_egg_info
running egg_info
creating mat2.egg-info
writing mat2.egg-info/PKG-INFO
writing dependency_links to mat2.egg-info/dependency_links.txt
writing requirements to mat2.egg-info/requires.txt
writing top-level names to mat2.egg-info/top_level.txt
writing manifest file 'mat2.egg-info/SOURCES.txt'
reading manifest file 'mat2.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'mat2.egg-info/SOURCES.txt'
Copying mat2.egg-info to build/bdist.linux-x86_64/wheel/mat2-0.12.4-py3.10.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/mat2-0.12.4.data
creating build/bdist.linux-x86_64/wheel/mat2-0.12.4.data/scripts
copying build/scripts-3.10/mat2 -> build/bdist.linux-x86_64/wheel/mat2-0.12.4.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/mat2-0.12.4.data/scripts/mat2 to 755
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/mat2-0.12.4.dist-info/WHEEL
creating 'dist/mat2-0.12.4-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'libmat2/__init__.py'
adding 'libmat2/abstract.py'
adding 'libmat2/archive.py'
adding 'libmat2/audio.py'
adding 'libmat2/bubblewrap.py'
adding 'libmat2/epub.py'
adding 'libmat2/exiftool.py'
adding 'libmat2/harmless.py'
adding 'libmat2/images.py'
adding 'libmat2/office.py'
adding 'libmat2/parser_factory.py'
adding 'libmat2/pdf.py'
adding 'libmat2/torrent.py'
adding 'libmat2/video.py'
adding 'libmat2/web.py'
adding 'mat2-0.12.4.data/scripts/mat2'
adding 'mat2-0.12.4.dist-info/LICENSE'
adding 'mat2-0.12.4.dist-info/METADATA'
adding 'mat2-0.12.4.dist-info/WHEEL'
adding 'mat2-0.12.4.dist-info/top_level.txt'
adding 'mat2-0.12.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./mat2-0.12.4-py3-none-any.whl
Requirement already satisfied: pycairo in /nix/store/7pm86skpp84ksrdnsr4rsc3smcrlnjll-python3.10-pycairo-1.21.0/lib/python3.10/site-packages (from mat2==0.12.4) (1.21.0)
Requirement already satisfied: PyGObject in /nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages (from mat2==0.12.4) (3.42.1)
Requirement already satisfied: mutagen in /nix/store/kihsw96131az95y7pyl2m7dwy9n8xzah-python3.10-mutagen-1.45.1/lib/python3.10/site-packages (from mat2==0.12.4) (1.45.1)
Installing collected packages: mat2
Successfully installed mat2-0.12.4
/build/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
glibPreFixupPhase
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
giDiscoverSelf
@nix { "action": "setPhase", "phase": "gappsWrapperArgsHook" }
gappsWrapperArgsHook
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
Wrapping program '/nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4/bin/mat2'
shrinking RPATHs of ELF executables and libraries in /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4
shrinking /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4/bin/mat2
gzipping man pages under /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4/share/man/
strip is /nix/store/2vqbkw1s50pvk970k06wkzialgk7jp7v-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4/lib  /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4/bin 
patching script interpreter paths in /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4
checking for references to /build/ in /nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4...
Rewriting #!/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/bin/python3.10 to #!/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5
wrapping `/nix/store/i0b2vqaca7sqpm5blga8pmkf0f8qpqmy-python3.10-mat2-0.12.4/bin/.mat2-wrapped'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
tests.test_climat2 (unittest.loader._FailedTest) ... ERROR
tests.test_corrupted_files (unittest.loader._FailedTest) ... ERROR
tests.test_deep_cleaning (unittest.loader._FailedTest) ... ERROR
tests.test_libmat2 (unittest.loader._FailedTest) ... ERROR
tests.test_lightweight_cleaning (unittest.loader._FailedTest) ... ERROR
tests.test_policy (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: tests.test_climat2 (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_climat2
Traceback (most recent call last):
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_climat2.py", line 9, in <module>
    from libmat2 import images, parser_factory
  File "/build/source/libmat2/images.py", line 9, in <module>
    gi.require_version('GdkPixbuf', '2.0')
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace GdkPixbuf not available


======================================================================
ERROR: tests.test_corrupted_files (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_corrupted_files
Traceback (most recent call last):
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_corrupted_files.py", line 12, in <module>
    from libmat2 import pdf, images, audio, office, parser_factory, torrent
  File "/build/source/libmat2/pdf.py", line 15, in <module>
    gi.require_version('Poppler', '0.18')
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Poppler not available


======================================================================
ERROR: tests.test_deep_cleaning (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_deep_cleaning
Traceback (most recent call last):
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_deep_cleaning.py", line 9, in <module>
    from libmat2 import office, parser_factory
  File "/build/source/libmat2/office.py", line 11, in <module>
    from .archive import ZipParser
  File "/build/source/libmat2/archive.py", line 12, in <module>
    from . import abstract, UnknownMemberPolicy, parser_factory
  File "/build/source/libmat2/parser_factory.py", line 30, in <module>
    __load_all_parsers()
  File "/build/source/libmat2/parser_factory.py", line 27, in __load_all_parsers
    importlib.import_module('.' + name, package='libmat2')
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/build/source/libmat2/epub.py", line 10, in <module>
    class EPUBParser(archive.ZipParser):
AttributeError: partially initialized module 'libmat2.archive' has no attribute 'ZipParser' (most likely due to a circular import)


======================================================================
ERROR: tests.test_libmat2 (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_libmat2
Traceback (most recent call last):
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_libmat2.py", line 11, in <module>
    from libmat2 import pdf, images, audio, office, parser_factory, torrent, harmless
  File "/build/source/libmat2/pdf.py", line 15, in <module>
    gi.require_version('Poppler', '0.18')
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Poppler not available


======================================================================
ERROR: tests.test_lightweight_cleaning (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_lightweight_cleaning
Traceback (most recent call last):
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_lightweight_cleaning.py", line 7, in <module>
    from libmat2 import pdf, images, torrent
  File "/build/source/libmat2/pdf.py", line 15, in <module>
    gi.require_version('Poppler', '0.18')
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Poppler not available


======================================================================
ERROR: tests.test_policy (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.test_policy
Traceback (most recent call last):
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/test_policy.py", line 7, in <module>
    from libmat2 import office, UnknownMemberPolicy
  File "/build/source/libmat2/office.py", line 11, in <module>
    from .archive import ZipParser
  File "/build/source/libmat2/archive.py", line 12, in <module>
    from . import abstract, UnknownMemberPolicy, parser_factory
  File "/build/source/libmat2/parser_factory.py", line 30, in <module>
    __load_all_parsers()
  File "/build/source/libmat2/parser_factory.py", line 27, in __load_all_parsers
    importlib.import_module('.' + name, package='libmat2')
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/build/source/libmat2/epub.py", line 10, in <module>
    class EPUBParser(archive.ZipParser):
AttributeError: partially initialized module 'libmat2.archive' has no attribute 'ZipParser' (most likely due to a circular import)


----------------------------------------------------------------------
Ran 6 tests in 0.000s

FAILED (errors=6)

```
### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220721.a65b5b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(wyndon): `""`
 - nixpkgs: `/nix/store/xsqw5wd5lqgjz3z752zbnywp8zjxv4nw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184013
