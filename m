From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitAndTools.git-review fails to build on nixpkgs master
Date: Sat, 10 Apr 2021 13:57:05 +0000
Message-ID: <119037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119037
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A gitAndTools.git-review
building '/nix/store/dpbmpbmhmpl0zng4djr2p7i1nifzm02r-git-review-1.28.0.drv'...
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
unpacking sources
unpacking source archive /nix/store/wfg7fdl2312iir6hh5czivrdf933cw5p-1.28.0.tar.gz
source root is git-review
setting SOURCE_DATE_EPOCH to timestamp 1552919847 of file git-review/tox.ini
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'description-file' will not be supported in future versions. Please use the underscore name 'description_file' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'author-email' will not be supported in future versions. Please use the underscore name 'author_email' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'home-page' will not be supported in future versions. Please use the underscore name 'home_page' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'project-url' will not be supported in future versions. Please use the underscore name 'project_url' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'description-file' will not be supported in future versions. Please use the underscore name 'description_file' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'author-email' will not be supported in future versions. Please use the underscore name 'author_email' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'home-page' will not be supported in future versions. Please use the underscore name 'home_page' instead
  warnings.warn(
/nix/store/q74b4wdqspvxpz7ibs72nvi0rbn5sk3m-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/dist.py:642: UserWarning: Usage of dash-separated 'project-url' will not be supported in future versions. Please use the underscore name 'project_url' instead
  warnings.warn(
running bdist_wheel
The [wheel] section is deprecated. Use [bdist_wheel] instead.
running build
running build_py
creating build
creating build/lib
creating build/lib/git_review
copying git_review/cmd.py -> build/lib/git_review
copying git_review/__init__.py -> build/lib/git_review
creating build/lib/git_review/tests
copying git_review/tests/utils.py -> build/lib/git_review/tests
copying git_review/tests/test_unit.py -> build/lib/git_review/tests
copying git_review/tests/test_git_review.py -> build/lib/git_review/tests
copying git_review/tests/prepare.py -> build/lib/git_review/tests
copying git_review/tests/check_test_id_hashes.py -> build/lib/git_review/tests
copying git_review/tests/__init__.py -> build/lib/git_review/tests
running egg_info
creating git_review.egg-info
writing git_review.egg-info/PKG-INFO
writing dependency_links to git_review.egg-info/dependency_links.txt
writing entry points to git_review.egg-info/entry_points.txt
writing requirements to git_review.egg-info/requires.txt
writing top-level names to git_review.egg-info/top_level.txt
[pbr] Processing SOURCES.txt
writing manifest file 'git_review.egg-info/SOURCES.txt'
warning: no files found matching 'AUTHORS'
warning: no files found matching 'ChangeLog'
warning: no previously-included files found matching '.gitignore'
warning: no previously-included files found matching '.gitreview'
warning: no previously-included files matching '*.pyc' found anywhere in distribution
reading manifest template 'MANIFEST.in'
warning: no files found matching 'AUTHORS'
warning: no files found matching 'ChangeLog'
writing manifest file 'git_review.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
[pbr] Generating AUTHORS
[pbr] AUTHORS complete (0.0s)
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/git_review
creating build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/tests/__init__.py -> build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/tests/check_test_id_hashes.py -> build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/tests/prepare.py -> build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/tests/test_git_review.py -> build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/tests/test_unit.py -> build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/tests/utils.py -> build/bdist.linux-x86_64/wheel/git_review/tests
copying build/lib/git_review/__init__.py -> build/bdist.linux-x86_64/wheel/git_review
copying build/lib/git_review/cmd.py -> build/bdist.linux-x86_64/wheel/git_review
running install_data
creating build/bdist.linux-x86_64/wheel/git_review-1.28.0.data
creating build/bdist.linux-x86_64/wheel/git_review-1.28.0.data/data
creating build/bdist.linux-x86_64/wheel/git_review-1.28.0.data/data/share
creating build/bdist.linux-x86_64/wheel/git_review-1.28.0.data/data/share/man
creating build/bdist.linux-x86_64/wheel/git_review-1.28.0.data/data/share/man/man1
copying git-review.1 -> build/bdist.linux-x86_64/wheel/git_review-1.28.0.data/data/share/man/man1
running install_egg_info
Copying git_review.egg-info to build/bdist.linux-x86_64/wheel/git_review-1.28.0-py3.8.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/git_review-1.28.0.dist-info/WHEEL
creating 'dist/git_review-1.28.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'git_review/__init__.py'
adding 'git_review/cmd.py'
adding 'git_review/tests/__init__.py'
adding 'git_review/tests/check_test_id_hashes.py'
adding 'git_review/tests/prepare.py'
adding 'git_review/tests/test_git_review.py'
adding 'git_review/tests/test_unit.py'
adding 'git_review/tests/utils.py'
adding 'git_review-1.28.0.data/data/share/man/man1/git-review.1'
adding 'git_review-1.28.0.dist-info/LICENSE'
adding 'git_review-1.28.0.dist-info/METADATA'
adding 'git_review-1.28.0.dist-info/WHEEL'
adding 'git_review-1.28.0.dist-info/entry_points.txt'
adding 'git_review-1.28.0.dist-info/top_level.txt'
adding 'git_review-1.28.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/git-review/dist /build/git-review
Processing ./git_review-1.28.0-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement six (from git-review)
ERROR: No matching distribution found for six
builder for '/nix/store/dpbmpbmhmpl0zng4djr2p7i1nifzm02r-git-review-1.28.0.drv' failed with exit code 1
error: build of '/nix/store/dpbmpbmhmpl0zng4djr2p7i1nifzm02r-git-review-1.28.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119037
