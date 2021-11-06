From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 01:33:02 +0000
Message-ID: <144808.c962337986@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962337986
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error log:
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ms7pfzajzqnw2glwzpdaaiyf98j0lzky-git-aggregator-2.1.0.tar.gz
source root is git-aggregator-2.1.0
setting SOURCE_DATE_EPOCH to timestamp 1632303356 of file git-aggregator-2.1.0/setup.cfg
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
creating build/lib/git_aggregator
copying git_aggregator/utils.py -> build/lib/git_aggregator
copying git_aggregator/repo.py -> build/lib/git_aggregator
copying git_aggregator/main.py -> build/lib/git_aggregator
copying git_aggregator/log.py -> build/lib/git_aggregator
copying git_aggregator/exception.py -> build/lib/git_aggregator
copying git_aggregator/config.py -> build/lib/git_aggregator
copying git_aggregator/_compat.py -> build/lib/git_aggregator
copying git_aggregator/__init__.py -> build/lib/git_aggregator
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/__init__.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/_compat.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/config.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/exception.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/log.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/main.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/repo.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/utils.py -> build/bdist.linux-x86_64/wheel/git_aggregator
running install_egg_info
running egg_info
writing git_aggregator.egg-info/PKG-INFO
writing dependency_links to git_aggregator.egg-info/dependency_links.txt
writing entry points to git_aggregator.egg-info/entry_points.txt
writing requirements to git_aggregator.egg-info/requires.txt
writing top-level names to git_aggregator.egg-info/top_level.txt
listing git files failed - pretending there aren't any
reading manifest file 'git_aggregator.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'git_aggregator.egg-info/SOURCES.txt'
Copying git_aggregator.egg-info to build/bdist.linux-x86_64/wheel/git_aggregator-2.1.0-py3.9.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/git_aggregator-2.1.0.dist-info/WHEEL
creating 'dist/git_aggregator-2.1.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'git_aggregator/__init__.py'
adding 'git_aggregator/_compat.py'
adding 'git_aggregator/config.py'
adding 'git_aggregator/exception.py'
adding 'git_aggregator/log.py'
adding 'git_aggregator/main.py'
adding 'git_aggregator/repo.py'
adding 'git_aggregator/utils.py'
adding 'git_aggregator-2.1.0.dist-info/LICENSE'
adding 'git_aggregator-2.1.0.dist-info/METADATA'
adding 'git_aggregator-2.1.0.dist-info/WHEEL'
adding 'git_aggregator-2.1.0.dist-info/entry_points.txt'
adding 'git_aggregator-2.1.0.dist-info/top_level.txt'
adding 'git_aggregator-2.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/git-aggregator-2.1.0/dist /build/git-aggregator-2.1.0
Processing ./git_aggregator-2.1.0-py3-none-any.whl
Requirement already satisfied: kaptan in /nix/store/5mlg3bi6smkdzwkn4y8prddapi4g21mi-python3.9-kaptan-0.5.12/lib/python3.9/site-packages>
Requirement already satisfied: colorama in /nix/store/wark7kwccm3kn06h5xwhhvv5rcg8331i-python3.9-colorama-0.4.4/lib/python3.9/site-packa>
Requirement already satisfied: argcomplete in /nix/store/miha55k74gqiw600adi29nk5ajykk8sm-python3.9-argcomplete-1.12.3/lib/python3.9/sit>
Requirement already satisfied: requests in /nix/store/wnd6rnxc2hqsam2r280xv4yy1bygd08n-python3.9-requests-2.26.0/lib/python3.9/site-pack>
Requirement already satisfied: PyYAML<6,>=3.13 in /nix/store/v4hhw9hikcc98vxmiyzq6p2mgrwszscp-python3.9-PyYAML-5.4.1.1/lib/python3.9/sit>
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/q6zv2g1pyjfzxphgsvr0qbm2xbfvx7jq-python3.9-certifi-2021.10.08/lib/python>
Requirement already satisfied: urllib3<1.27,>=1.21.1 in /nix/store/lg6hps3px9isdhcm5jhv4x3c3xwpz3i7-python3.9-urllib3-1.26.7/lib/python3>
Requirement already satisfied: idna<4,>=2.5 in /nix/store/bx6dm7hzd6dnbaifj0ydhiwxfqf90125-python3.9-idna-3.2/lib/python3.9/site-package>
Requirement already satisfied: charset-normalizer~=2.0.0 in /nix/store/hmci2h8g3rydi7qrc9h2nmyvw9kff8l9-python3.9-charset-normalizer-2.0>
Installing collected packages: git-aggregator
Successfully installed git-aggregator-2.1.0
/build/git-aggregator-2.1.0
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzia9hw5nd35lnfbwla5r09vw2j9q76a-git-aggregator-2.1.0
strip is /nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzia9hw5nd35lnfbwla5r09vw2j9q76a-git-aggregator-2.1.0/lib  /nix/store/gzia9hw5>
patching script interpreter paths in /nix/store/gzia9hw5nd35lnfbwla5r09vw2j9q76a-git-aggregator-2.1.0
checking for references to /build/ in /nix/store/gzia9hw5nd35lnfbwla5r09vw2j9q76a-git-aggregator-2.1.0...
Rewriting #!/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9 to #!/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-pyt>
wrapping `/nix/store/gzia9hw5nd35lnfbwla5r09vw2j9q76a-git-aggregator-2.1.0/bin/gitaggregate'...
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
@nix { "action": "setPhase", "phase": "setuptoolsCheckPhase" }
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point in>
running egg_info
writing git_aggregator.egg-info/PKG-INFO
writing dependency_links to git_aggregator.egg-info/dependency_links.txt
writing entry points to git_aggregator.egg-info/entry_points.txt
writing requirements to git_aggregator.egg-info/requires.txt
writing top-level names to git_aggregator.egg-info/top_level.txt
listing git files failed - pretending there aren't any
reading manifest file 'git_aggregator.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'git_aggregator.egg-info/SOURCES.txt'
running build_ext
test_depth (tests.test_repo.TestRepo)
Ensure `depth` is used correctly. ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpgyrx92zmtest_repo/remote1/.git/
[master (root-commit) abdb21a] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master fd8a175] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 854ec0e] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:36] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmpgyrx92zmtest_repo/dst
(I) [01:31:36] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmpgyrx92zmtest_repo/dst
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ['git', 'init', '/build/tmpgyr>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpgyrx92zmtest_repo/dst/.git/
(I) [01:31:36] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg'
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:36] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmpgyrx92zmtest_repo/remote1>
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ['git', 'remote', 'add', 'r1',>
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:36] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r2 <file:///build/tmpgyrx92zmtest_repo/remote2>
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ['git', 'remote', 'add', 'r2',>
(I) [01:31:36] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ('git', 'fetch', '--depth', '2>
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
From file:///build/tmpgyrx92zmtest_repo/remote1
 * branch            master     -> FETCH_HEAD
 * [new branch]      master     -> r1/master
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ('git', 'fetch', '--depth', '2>
remote: Enumerating objects: 4, done.
remote: Counting objects:  25% (1/4)^Mremote: Counting objects:  50% (2/4)^Mremote: Counting objects:  75% (3/4)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 242 bytes | >
From file:///build/tmpgyrx92zmtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
 * [new branch]      b2         -> r2/b2
(I) [01:31:36] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, master
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ('git', 'pull', '--no-edit', '>
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
From file:///build/tmpgyrx92zmtest_repo/remote1
 * branch            master     -> FETCH_HEAD
(I) [01:31:36] git_aggregator.repo  MainThread  repo._merge():264 Pull r2, b2
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgyrx92zmtest_repo/dst> call ('git', 'pull', '--no-edit', '>
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
From file:///build/tmpgyrx92zmtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
hint: You have divergent branches and need to specify how to reconcile them.
hint: You can do so by running one of the following commands sometime before
hint: your next pull:
hint:
hint:   git config pull.rebase false  # merge (the default strategy)
hint:   git config pull.rebase true   # rebase
hint:   git config pull.ff only       # fast-forward only
hint:
hint: You can replace "git config" with "git config --global" to set a default
hint: preference for all repositories. You can also pass --rebase, --no-rebase,
hint: or --ff-only on the command line to override the configured default per
hint: invocation.
fatal: Need to specify how to reconcile divergent branches.
(E) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():162 /build/tmpgyrx92zmtest_repo/dst> error calling ('git', 'pull', '--no>
ERROR
test_depth_1 (tests.test_repo.TestRepo)
Ensure a simple shallow clone with 1 commit works. ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpgdld3iettest_repo/remote1/.git/
[master (root-commit) abdb21a] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master fd8a175] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 854ec0e] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:36] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmpgdld3iettest_repo/dst
(I) [01:31:36] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmpgdld3iettest_repo/dst
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgdld3iettest_repo/dst> call ['git', 'init', '/build/tmpgdl>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpgdld3iettest_repo/dst/.git/
(I) [01:31:36] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch master
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgdld3iettest_repo/dst> call ['git', 'checkout', '-B', 'mas>
Switched to a new branch 'master'
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgdld3iettest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:36] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote shallow <file:///build/tmpgdld3iettest_repo/remote1>
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgdld3iettest_repo/dst> call ['git', 'remote', 'add', 'shal>
(I) [01:31:36] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgdld3iettest_repo/dst> call ('git', 'fetch', '--depth', '1>
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 212 bytes | >
From file:///build/tmpgdld3iettest_repo/remote1
 * branch            master     -> FETCH_HEAD
 * [new branch]      master     -> shallow/master
(I) [01:31:36] git_aggregator.repo  MainThread  repo._merge():264 Pull shallow, master
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpgdld3iettest_repo/dst> call ('git', 'pull', '--no-edit', '>
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
From file:///build/tmpgdld3iettest_repo/remote1
 * branch            master     -> FETCH_HEAD
(I) [01:31:36] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:36] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmpgdld3iettest_repo/dst
ok
test_force (tests.test_repo.TestRepo)
Ensure --force works fine. ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmph5uzypvbtest_repo/remote1/.git/
[master (root-commit) abdb21a] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master fd8a175] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 854ec0e] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:36] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmph5uzypvbtest_repo/dst
(I) [01:31:36] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmph5uzypvbtest_repo/dst
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'init', '/build/tmph5u>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmph5uzypvbtest_repo/dst/.git/
(I) [01:31:36] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg1
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg1'
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:36] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmph5uzypvbtest_repo/remote1>
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'remote', 'add', 'r1',>
(I) [01:31:36] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:36] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 187 bytes | >
From file:///build/tmph5uzypvbtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmph5uzypvbtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmph5uzypvbtest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmph5uzypvbtest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Reset branch 'agg1'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():303 Remote already exists r1 <file:///build/tmph5uzypvbtest_repo/remo>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
From file:///build/tmph5uzypvbtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._check_status():220 Checking repo status
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'status', '--porcelain>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmph5uzypvbtest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Reset branch 'agg1'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():303 Remote already exists r1 <file:///build/tmph5uzypvbtest_repo/remo>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
From file:///build/tmph5uzypvbtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._reset_to():241 Reset branch to r1 tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'ls-remote', 'r1', 'ta>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'reset', '--hard', 'ab>
HEAD is now at abdb21a initial commit
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmph5uzypvbtest_repo/dst> call ['git', 'clean', '-ffd']
Removing dummy
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmph5uzypvbtest_repo/dst
ok
test_minimal (tests.test_repo.TestRepo) ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmp_zwkt4sitest_repo/remote1/.git/
[master (root-commit) 99df9b7] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master 53d2645] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 929f5fa] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmp_zwkt4sitest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmp_zwkt4sitest_repo/dst
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_zwkt4sitest_repo/dst> call ['git', 'init', '/build/tmp_zw>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmp_zwkt4sitest_repo/dst/.git/
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_zwkt4sitest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg1'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_zwkt4sitest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmp_zwkt4sitest_repo/remote1>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_zwkt4sitest_repo/dst> call ['git', 'remote', 'add', 'r1',>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_zwkt4sitest_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 187 bytes | >
From file:///build/tmp_zwkt4sitest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_zwkt4sitest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmp_zwkt4sitest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmp_zwkt4sitest_repo/dst
ok
test_multithreading (tests.test_repo.TestRepo)
Clone two repos and do a merge in a third one, simultaneously. ... hint: Using 'master' as the name for the initial branch. This default>
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpzjm87x8utest_repo/remote1/.git/
[master (root-commit) 99df9b7] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master 53d2645] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 929f5fa] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(D) [01:31:37] git_aggregator.main  repo1  main.aggregate_repo():213 <git_aggregator.repo.Repo object at 0x7ffff6bb3eb0>
(D) [01:31:37] git_aggregator.main  repo2  main.aggregate_repo():213 <git_aggregator.repo.Repo object at 0x7ffff5cd9fa0>
(I) [01:31:37] git_aggregator.repo  repo2  repo.aggregate():173 Start aggregation of /build/tmpzjm87x8utest_repo/repo2
(I) [01:31:37] git_aggregator.repo  repo1  repo.aggregate():173 Start aggregation of /build/tmpzjm87x8utest_repo/repo1
(I) [01:31:37] git_aggregator.repo  repo2  repo.init_repository():196 Init empty git repository in /build/tmpzjm87x8utest_repo/repo2
(D) [01:31:37] git_aggregator.main  repo3  main.aggregate_repo():213 <git_aggregator.repo.Repo object at 0x7ffff5cd9a30>
(I) [01:31:37] git_aggregator.repo  repo1  repo.init_repository():196 Init empty git repository in /build/tmpzjm87x8utest_repo/repo1
(D) [01:31:37] git_aggregator.repo  repo2  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo2> call ['git', 'init', '/build/tmpzjm87x>
(I) [01:31:37] git_aggregator.repo  repo3  repo.aggregate():173 Start aggregation of /build/tmpzjm87x8utest_repo/repo3
(D) [01:31:37] git_aggregator.repo  repo1  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo1> call ['git', 'init', '/build/tmpzjm87x>
(I) [01:31:37] git_aggregator.repo  repo3  repo.init_repository():196 Init empty git repository in /build/tmpzjm87x8utest_repo/repo3
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ['git', 'init', '/build/tmpzjm87x>
Initialized empty Git repository in /build/tmpzjm87x8utest_repo/repo2/.git/
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpzjm87x8utest_repo/repo1/.git/
(I) [01:31:37] git_aggregator.repo  repo2  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  repo2  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo2> call ['git', 'checkout', '-B', 'agg']
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
(I) [01:31:37] git_aggregator.repo  repo1  repo._switch_to_branch():255 Switch to branch agg
Initialized empty Git repository in /build/tmpzjm87x8utest_repo/repo3/.git/
(D) [01:31:37] git_aggregator.repo  repo1  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo1> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
(I) [01:31:37] git_aggregator.repo  repo3  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ['git', 'checkout', '-B', 'agg']
(D) [01:31:37] git_aggregator.repo  repo2  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo2> call ['git', 'remote', '-v']
Switched to a new branch 'agg'
(D) [01:31:37] git_aggregator.repo  repo1  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo1> call ['git', 'remote', '-v']
Switched to a new branch 'agg'
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  repo2  repo._set_remote():306 Adding remote r2 <file:///build/tmpzjm87x8utest_repo/remote2>
(I) [01:31:37] git_aggregator.repo  repo1  repo._set_remote():306 Adding remote r1 <file:///build/tmpzjm87x8utest_repo/remote1>
(D) [01:31:37] git_aggregator.repo  repo2  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo2> call ['git', 'remote', 'add', 'r2', 'f>
(D) [01:31:37] git_aggregator.repo  repo1  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo1> call ['git', 'remote', 'add', 'r1', 'f>
(I) [01:31:37] git_aggregator.repo  repo3  repo._set_remote():306 Adding remote r1 <file:///build/tmpzjm87x8utest_repo/remote1>
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ['git', 'remote', 'add', 'r1', 'f>
(I) [01:31:37] git_aggregator.repo  repo2  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  repo2  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo2> call ('git', 'fetch', 'r2', 'b2')
(I) [01:31:37] git_aggregator.repo  repo1  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  repo1  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo1> call ('git', 'fetch', 'r1', 'tag1')
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  repo3  repo._set_remote():306 Adding remote r2 <file:///build/tmpzjm87x8utest_repo/remote2>
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ['git', 'remote', 'add', 'r2', 'f>
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  33% (1/3)^Mremote: Compressing objects:  66% (2/3)^Mremote: Compressing objects: 100% (3/3)^Mremote: Compr>
remote: Total 6 (delta 0), reused 3 (delta 0), pack-reused 0
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
(I) [01:31:37] git_aggregator.repo  repo3  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ('git', 'fetch', 'r1', 'tag1')
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 187 bytes | >
From file:///build/tmpzjm87x8utest_repo/remote2
 * branch            b2         -> FETCH_HEAD
 * [new branch]      b2         -> r2/b2
From file:///build/tmpzjm87x8utest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  repo2  repo._merge():264 Pull r2, b2
(D) [01:31:37] git_aggregator.repo  repo2  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo2> call ('git', 'pull', '--no-edit', 'r2'>
(I) [01:31:37] git_aggregator.repo  repo1  repo._merge():264 Pull r1, tag1
(D) [01:31:37] git_aggregator.repo  repo1  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo1> call ('git', 'pull', '--no-edit', 'r1'>
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 187 bytes | >
From file:///build/tmpzjm87x8utest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ('git', 'fetch', 'r2', 'b2')
From file:///build/tmpzjm87x8utest_repo/remote2
 * branch            b2         -> FETCH_HEAD
From file:///build/tmpzjm87x8utest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  repo1  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  repo1  repo.aggregate():193 End aggregation of /build/tmpzjm87x8utest_repo/repo1
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  33% (1/3)^Mremote: Compressing objects:  66% (2/3)^Mremote: Compressing objects: 100% (3/3)^Mremote: Compr>
remote: Total 6 (delta 0), reused 3 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
From file:///build/tmpzjm87x8utest_repo/remote2
 * branch            b2         -> FETCH_HEAD
 * [new branch]      b2         -> r2/b2
(I) [01:31:37] git_aggregator.repo  repo3  repo._merge():264 Pull r1, tag1
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ('git', 'pull', '--no-edit', 'r1'>
From file:///build/tmpzjm87x8utest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  repo2  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  repo2  repo.aggregate():193 End aggregation of /build/tmpzjm87x8utest_repo/repo2
(I) [01:31:37] git_aggregator.repo  repo3  repo._merge():264 Pull r2, b2
(D) [01:31:37] git_aggregator.repo  repo3  repo.log_call():158 /build/tmpzjm87x8utest_repo/repo3> call ('git', 'pull', '--no-edit', 'r2'>
From file:///build/tmpzjm87x8utest_repo/remote2
 * branch            b2         -> FETCH_HEAD
Updating 99df9b7..929f5fa
Fast-forward
 tracked2 | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
(I) [01:31:37] git_aggregator.repo  repo3  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  repo3  repo.aggregate():193 End aggregation of /build/tmpzjm87x8utest_repo/repo3
ok
test_push_missing_remote (tests.test_repo.TestRepo) ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpq75krnt4test_repo/remote1/.git/
[master (root-commit) 99df9b7] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master 53d2645] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 929f5fa] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmpq75krnt4test_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmpq75krnt4test_repo/dst
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ['git', 'init', '/build/tmpq75>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpq75krnt4test_repo/dst/.git/
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmpq75krnt4test_repo/remote1>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ['git', 'remote', 'add', 'r1',>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r2 <file:///build/tmpq75krnt4test_repo/remote2>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ['git', 'remote', 'add', 'r2',>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
From file:///build/tmpq75krnt4test_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.
remote: Counting objects:  25% (1/4)^Mremote: Counting objects:  50% (2/4)^Mremote: Counting objects:  75% (3/4)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 242 bytes | >
From file:///build/tmpq75krnt4test_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmpq75krnt4test_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r2, b'929f5fafc6f5ec0ed01217675ce923a06bd07d2f'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpq75krnt4test_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmpq75krnt4test_repo/remote2
 * branch            929f5fafc6f5ec0ed01217675ce923a06bd07d2f -> FETCH_HEAD
Updating 99df9b7..929f5fa
Fast-forward
 tracked2 | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmpq75krnt4test_repo/dst
/build/git-aggregator-2.1.0/tests/test_repo.py:176: DeprecationWarning: Please use assertEqual instead.
  self.assertEquals(
ok
test_simple_merge (tests.test_repo.TestRepo) ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpt_goucyetest_repo/remote1/.git/
[master (root-commit) 99df9b7] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
Receiving objects:  33% (1/3)^Mremote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master 53d2645] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 929f5fa] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmpt_goucyetest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmpt_goucyetest_repo/dst
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'init', '/build/tmpt_g>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmpt_goucyetest_repo/dst/.git/
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmpt_goucyetest_repo/remote1>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'remote', 'add', 'r1',>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r2 <file:///build/tmpt_goucyetest_repo/remote2>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'remote', 'add', 'r2',>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
From file:///build/tmpt_goucyetest_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.
remote: Counting objects:  25% (1/4)^Mremote: Counting objects:  50% (2/4)^Mremote: Counting objects:  75% (3/4)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 242 bytes | >
From file:///build/tmpt_goucyetest_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmpt_goucyetest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r2, b'929f5fafc6f5ec0ed01217675ce923a06bd07d2f'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmpt_goucyetest_repo/remote2
 * branch            929f5fafc6f5ec0ed01217675ce923a06bd07d2f -> FETCH_HEAD
Updating 99df9b7..929f5fa
Fast-forward
 tracked2 | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmpt_goucyetest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.push():215 Push agg to r1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'push', '-f', 'r1', 'a>
Enumerating objects: 4, done.
Counting objects:  25% (1/4)^MCounting objects:  50% (2/4)^MCounting objects:  75% (3/4)^MCounting objects: 100% (4/4)^MCounting objects>
Delta compression using up to 6 threads
Compressing objects:  50% (1/2)^MCompressing objects: 100% (2/2)^MCompressing objects: 100% (2/2), done.
Writing objects:  33% (1/3)^MWriting objects:  66% (2/3)^MWriting objects: 100% (3/3)^MWriting objects: 100% (3/3), 262 bytes | 262.00 K>
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
To file:///build/tmpt_goucyetest_repo/remote1
 * [new branch]      agg -> agg
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmpt_goucyetest_repo/dst> call ['git', 'ls-remote', 'r1', 'ag>
/build/git-aggregator-2.1.0/tests/test_repo.py:150: DeprecationWarning: Please use assertEqual instead.
  self.assertEquals(rtype, 'branch')
ok
test_update_aggregate (tests.test_repo.TestRepo) ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmptvtsx3ertest_repo/remote1/.git/
[master (root-commit) 99df9b7] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master 53d2645] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 929f5fa] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmptvtsx3ertest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmptvtsx3ertest_repo/dst
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ['git', 'init', '/build/tmptvt>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmptvtsx3ertest_repo/dst/.git/
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmptvtsx3ertest_repo/remote1>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ['git', 'remote', 'add', 'r1',>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r2 <file:///build/tmptvtsx3ertest_repo/remote2>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ['git', 'remote', 'add', 'r2',>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
From file:///build/tmptvtsx3ertest_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.
remote: Counting objects:  25% (1/4)^Mremote: Counting objects:  50% (2/4)^Mremote: Counting objects:  75% (3/4)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 242 bytes | >
From file:///build/tmptvtsx3ertest_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, master
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmptvtsx3ertest_repo/remote1
 * branch            master     -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r2, b'929f5fafc6f5ec0ed01217675ce923a06bd07d2f'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmptvtsx3ertest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmptvtsx3ertest_repo/remote2
 * branch            929f5fafc6f5ec0ed01217675ce923a06bd07d2f -> FETCH_HEAD
hint: You have divergent branches and need to specify how to reconcile them.
hint: You can do so by running one of the following commands sometime before
hint: your next pull:
hint:
hint:   git config pull.rebase false  # merge (the default strategy)
hint:   git config pull.rebase true   # rebase
hint:   git config pull.ff only       # fast-forward only
hint:
hint: You can replace "git config" with "git config --global" to set a default
hint: preference for all repositories. You can also pass --rebase, --no-rebase,
hint: or --ff-only on the command line to override the configured default per
hint: invocation.
fatal: Need to specify how to reconcile divergent branches.
(E) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():162 /build/tmptvtsx3ertest_repo/dst> error calling ('git', 'pull', '--no>
ERROR
test_update_aggregate_2 (tests.test_repo.TestRepo) ... hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmp_9poo8vatest_repo/remote1/.git/
[master (root-commit) 99df9b7] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects:  33% (1/3)^MReceiving objects:  66% (2/3)^MReceiving objects: 100% (3/3)^MReceiving objects: 100% (3/3), done.
[master 53d2645] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 929f5fa] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmp_9poo8vatest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo.init_repository():196 Init empty git repository in /build/tmp_9poo8vatest_repo/dst
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'init', '/build/tmp_9p>
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /build/tmp_9poo8vatest_repo/dst/.git/
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Switched to a new branch 'agg'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r1 <file:///build/tmp_9poo8vatest_repo/remote1>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'remote', 'add', 'r1',>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():306 Adding remote r2 <file:///build/tmp_9poo8vatest_repo/remote2>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'remote', 'add', 'r2',>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.
remote: Counting objects:  16% (1/6)^Mremote: Counting objects:  33% (2/6)^Mremote: Counting objects:  50% (3/6)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  16% (1/6)^MUnpacking objects:  33% (2/6)^MUnpacking objects:  50% (3/6)^MUnpacking objects:  66% (4/6)^MUnpacking ob>
From file:///build/tmp_9poo8vatest_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.
remote: Counting objects:  25% (1/4)^Mremote: Counting objects:  50% (2/4)^Mremote: Counting objects:  75% (3/4)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  33% (1/3)^MUnpacking objects:  66% (2/3)^MUnpacking objects: 100% (3/3)^MUnpacking objects: 100% (3/3), 242 bytes | >
From file:///build/tmp_9poo8vatest_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r1, b'99df9b7df623db9db00b9c5ffe4b412f7edbbce5'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmp_9poo8vatest_repo/remote1
 * branch            99df9b7df623db9db00b9c5ffe4b412f7edbbce5 -> FETCH_HEAD
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r2, b'929f5fafc6f5ec0ed01217675ce923a06bd07d2f'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmp_9poo8vatest_repo/remote2
 * branch            929f5fafc6f5ec0ed01217675ce923a06bd07d2f -> FETCH_HEAD
Updating 99df9b7..929f5fa
Fast-forward
 tracked2 | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmp_9poo8vatest_repo/dst
[master b24f2c8] new file on remote1
 1 file changed, 1 insertion(+)
 create mode 100644 tracked_new
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():173 Start aggregation of /build/tmp_9poo8vatest_repo/dst
(I) [01:31:37] git_aggregator.repo  MainThread  repo._switch_to_branch():255 Switch to branch agg
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'checkout', '-B', 'agg>
Reset branch 'agg'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():303 Remote already exists r1 <file:///build/tmp_9poo8vatest_repo/remo>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'remote', '-v']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._set_remote():303 Remote already exists r2 <file:///build/tmp_9poo8vatest_repo/remo>
(I) [01:31:37] git_aggregator.repo  MainThread  repo.fetch():201 Fetching required remotes
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 3, done.
remote: Counting objects:  33% (1/3)^Mremote: Counting objects:  66% (2/3)^Mremote: Counting objects: 100% (3/3)^Mremote: Counting objec>
remote: Compressing objects:  50% (1/2)^Mremote: Compressing objects: 100% (2/2)^Mremote: Compressing objects: 100% (2/2), done.
remote: Total 2 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects:  50% (1/2)^MUnpacking objects: 100% (2/2)^MUnpacking objects: 100% (2/2), 217 bytes | 217.00 KiB/s, done.
From file:///build/tmp_9poo8vatest_repo/remote1
   53d2645..b24f2c8  master     -> r1/master
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'fetch', 'r2')
(I) [01:31:37] git_aggregator.repo  MainThread  repo._check_status():220 Checking repo status
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'status', '--porcelain>
(I) [01:31:37] git_aggregator.repo  MainThread  repo._reset_to():241 Reset branch to r1 b'99df9b7df623db9db00b9c5ffe4b412f7edbbce5'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'ls-remote', 'r1', b'9>
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'reset', '--hard', b'9>
HEAD is now at 99df9b7 initial commit
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ['git', 'clean', '-ffd']
(I) [01:31:37] git_aggregator.repo  MainThread  repo._merge():264 Pull r2, b'929f5fafc6f5ec0ed01217675ce923a06bd07d2f'
(D) [01:31:37] git_aggregator.repo  MainThread  repo.log_call():158 /build/tmp_9poo8vatest_repo/dst> call ('git', 'pull', '--no-edit', '>
From file:///build/tmp_9poo8vatest_repo/remote2
 * branch            929f5fafc6f5ec0ed01217675ce923a06bd07d2f -> FETCH_HEAD
Updating 99df9b7..929f5fa
Fast-forward
 tracked2 | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
(I) [01:31:37] git_aggregator.repo  MainThread  repo._execute_shell_command_after():259 Execute shell after commands
(I) [01:31:37] git_aggregator.repo  MainThread  repo.aggregate():193 End aggregation of /build/tmp_9poo8vatest_repo/dst
ok
test_colors (tests.test_log.TestLog)
Test log.LEVEL_COLORS. ... (D) [01:31:37] tests.test_log  MainThread  test_log.test_colors():52 Color: Fore.BLUE
(D) [01:31:37] tests.test_log  MainThread  test_log.test_colors():52 Color: Fore.BLUE
(I) [01:31:37] tests.test_log  MainThread  test_log.test_colors():53 Color: Fore.GREEN
(I) [01:31:37] tests.test_log  MainThread  test_log.test_colors():53 Color: Fore.GREEN
(W) [01:31:37] tests.test_log  MainThread  test_log.test_colors():54 Color: Fore.YELLOW
(W) [01:31:37] tests.test_log  MainThread  test_log.test_colors():54 Color: Fore.YELLOW
(E) [01:31:37] tests.test_log  MainThread  test_log.test_colors():55 Color: Fore.RED
(E) [01:31:37] tests.test_log  MainThread  test_log.test_colors():55 Color: Fore.RED
(C) [01:31:37] tests.test_log  MainThread  test_log.test_colors():56 Color: Fore.RED
(C) [01:31:37] tests.test_log  MainThread  test_log.test_colors():56 Color: Fore.RED
ok
test_debug (tests.test_log.TestLog)
Test log.DebugLogFormatter. ... (D) [01:31:37] tests.test_log  MainThread  test_log.test_debug():42 This message SHOULD be visible.
(D) [01:31:37] tests.test_log  MainThread  test_log.test_debug():42 This message SHOULD be visible.
(I) [01:31:37] tests.test_log  MainThread  test_log.test_debug():43 Message from MainThread.
(I) [01:31:37] tests.test_log  MainThread  test_log.test_debug():43 Message from MainThread.
(I) [01:31:37] tests.test_log  repo_name  test_log.test_debug():46 Message from repo_name.
(I) [01:31:37] tests.test_log  repo_name  test_log.test_debug():46 Message from repo_name.
(I) [01:31:37] tests.test_log  MainThread  test_log.test_debug():47 Hello again from MainThread.
(I) [01:31:37] tests.test_log  MainThread  test_log.test_debug():47 Hello again from MainThread.
ok
test_info (tests.test_log.TestLog)
Test log.LogFormatter. ... (INFO) [01:31:37] tests.test_log  MainThread   Message from MainThread.
(I) [01:31:37] tests.test_log  MainThread  test_log.test_info():33 Message from MainThread.
(INFO) [01:31:37] tests.test_log  repo_name   Message from repo_name.
(I) [01:31:37] tests.test_log  repo_name  test_log.test_info():36 Message from repo_name.
(INFO) [01:31:37] tests.test_log  MainThread   Hello again from MainThread.
(I) [01:31:37] tests.test_log  MainThread  test_log.test_info():37 Hello again from MainThread.
ok
test_fetch_all_list (tests.test_config.TestConfig) ... ok
test_fetch_all_string (tests.test_config.TestConfig) ... ok
test_fetch_all_true (tests.test_config.TestConfig) ... ok
test_import_config (tests.test_config.TestConfig) ... /build/git-aggregator-2.1.0/tests/test_config.py:328: DeprecationWarning: Please u>
  self.assertEquals(len(repos), 1)
ok
test_import_config__not_found (tests.test_config.TestConfig) ... ok
test_import_config_expand_env (tests.test_config.TestConfig)
It should expand environment variables in the config. ... ok
test_import_config_expand_env_from_file (tests.test_config.TestConfig)
It should expand the config with variables form file. ... ok
test_load (tests.test_config.TestConfig) ... ok
test_load_defaults (tests.test_config.TestConfig) ... ok
test_load_merges_exception (tests.test_config.TestConfig) ... ok
test_load_remotes_exception (tests.test_config.TestConfig) ... ok
test_load_shell_command_after (tests.test_config.TestConfig)
Shell command after are alway parser as a list ... ok
test_load_target_exception (tests.test_config.TestConfig) ... ok
test_target_defaults (tests.test_config.TestConfig) ... ok

======================================================================
ERROR: test_depth (tests.test_repo.TestRepo)
Ensure `depth` is used correctly.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/git-aggregator-2.1.0/tests/test_repo.py", line 330, in test_depth
    repo.aggregate()
  File "/build/git-aggregator-2.1.0/git_aggregator/repo.py", line 191, in aggregate
    self._merge(merge)
  File "/build/git-aggregator-2.1.0/git_aggregator/repo.py", line 274, in _merge
    self.log_call(cmd, cwd=self.cwd)
  File "/build/git-aggregator-2.1.0/git_aggregator/repo.py", line 160, in log_call
    ret = callwith(cmd, **kw)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '('git', 'pull', '--no-edit', '--depth', '2', 'r2', 'b2')' returned non-zero exit status 128.

======================================================================
ERROR: test_update_aggregate (tests.test_repo.TestRepo)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/git-aggregator-2.1.0/tests/test_repo.py", line 207, in test_update_aggregate
    repo.aggregate()
  File "/build/git-aggregator-2.1.0/git_aggregator/repo.py", line 191, in aggregate
    self._merge(merge)
  File "/build/git-aggregator-2.1.0/git_aggregator/repo.py", line 274, in _merge
    self.log_call(cmd, cwd=self.cwd)
  File "/build/git-aggregator-2.1.0/git_aggregator/repo.py", line 160, in log_call
    ret = callwith(cmd, **kw)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '('git', 'pull', '--no-edit', 'r2', b'929f5fafc6f5ec0ed01217675ce923a06bd07d2f')' returned non-ze>

----------------------------------------------------------------------
Ran 26 tests in 1.252s

FAILED (errors=2)
Test failed: <unittest.runner.TextTestResult run=26 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=26 errors=2 failures=0>
</details>
