From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.39.4.0 -> 3.40.0.0
Date: Mon, 28 Nov 2022 21:25:30 +0000
Message-ID: <203509.c1329781593@nixpkgs.nixlore.dev>
In-Reply-To: <203509@nixpkgs.nixlore.dev>
References: <203509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203509#issuecomment-1329781593
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 203509` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- pgadmin
- python310Packages.pytest-ansible
- python39Packages.pytest-ansible

  1 package failed to build and already failed to build on hydra master:

- etesync-dav: log was empty

89 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- calibre
- cozy
- dyndnsc
- etebase-server (python310Packages.etebase-server)
- gkraken
- gwe
- home-assistant-component-tests.bmw_connected_drive
- kargo
- matrix-commander
- mirage-im
- opsdroid
- pantalaimon
- pantalaimon-headless
- parsedmarc (python310Packages.parsedmarc)
- pgadmin4
- python310Packages.aiofile
- python310Packages.aiomisc
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.apsw
- python310Packages.bimmer-connected
- python310Packages.caio
- python310Packages.dependency-injector
- python310Packages.etesync
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.flask-admin
- python310Packages.flask-security-too
- python310Packages.geoip2
- python310Packages.json-logging
- python310Packages.matrix-nio
- python310Packages.mocket
- python310Packages.nplusone
- python310Packages.ormar
- python310Packages.peewee
- python310Packages.pytelegrambotapi
- python310Packages.slowapi
- python310Packages.sopel
- python310Packages.strawberry-graphql
- ttp (python310Packages.ttp)
- python310Packages.wtf-peewee
- python39Packages.aiofile
- python39Packages.aiomisc
- python39Packages.ansible
- python39Packages.ansible-compat
- python39Packages.ansible-core
- python39Packages.ansible-kernel
- python39Packages.ansible-later
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.apsw
- python39Packages.bimmer-connected
- python39Packages.caio
- python39Packages.dependency-injector
- python39Packages.etebase-server
- python39Packages.etesync
- python39Packages.fastapi
- python39Packages.fastapi-mail
- python39Packages.flask-admin
- python39Packages.flask-security-too
- python39Packages.geoip2
- python39Packages.json-logging
- python39Packages.matrix-nio
- python39Packages.mocket
- python39Packages.nplusone
- python39Packages.ormar
- python39Packages.parsedmarc
- python39Packages.peewee
- python39Packages.pytelegrambotapi
- python39Packages.slowapi
- python39Packages.sopel
- python39Packages.strawberry-graphql
- python39Packages.ttp
- python39Packages.wtf-peewee
- s3ql
- semgrep
- soco-cli
- sqlite-web
- sublime-music
- theharvester
- vorta
- weechatScripts.weechat-matrix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ansible_2_12:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

got build log for '/nix/store/l2lqfcinp85k98fzg51mc663gq8nxa84-python3.10-ansible-core-2.12.10' from 'daemon'
When evaluating attribute ‘ansible_2_12’:
warning: unused-argument
Unused argument: `lib`.
Near pkgs/top-level/all-packages.nix:36900:18:
```
      |
36900 |   pkgsModule = { lib, options, ... }: {
      |                  ^
```
ansible_2_13:

got build log for '/nix/store/zasslnffxxdlk5ja195f43j1wjxdbv70-python3.10-ansible-core-2.13.6' from 'daemon'
When evaluating attribute ‘ansible_2_13’:
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/python-modules/ansible/core.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
ansible-later:

got build log for '/nix/store/1bnz0pf02hbz4lkngmsvry3pvaq4pdhx-python3.10-ansible-later-2.0.23' from 'daemon'
When evaluating attribute ‘ansible-later’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'unidiff = "0.7.3"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/ansible-later/default.nix:85:
```
   |
85 |     description = "Best practice scanner for Ansible roles and playbooks";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'toolz = "0.11.2' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/ansible-later/default.nix:85:
```
   |
85 |     description = "Best practice scanner for Ansible roles and playbooks";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

ansible:

got build log for '/nix/store/3bm82kcfz7gkh51krcfiqd7ky0ahsklj-python3.10-ansible-core-2.14.0' from 'daemon'
When evaluating attribute ‘ansible’:
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/python-modules/ansible/core.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
gwe:

got build log for '/nix/store/hysmrl14v4rix0q20jsqjb2z74l215lc-gwe-0.15.5' from 'daemon'
When evaluating attribute ‘gwe’:
warning: meson-cmake
Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/tools/misc/gwe/default.nix:53:3:
```
   |
53 |   nativeBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/tools/misc/gwe/default.nix:5:3:
```
  |
5 | , makeWrapper
  |   ^
```
home-assistant-component-tests.bmw_connected_drive:

got build log for '/nix/store/72xr4nmiv1ckrcswkhwd96ibyqzbnnl2-homeassistant-test-bmw_connected_drive-2022.11.4' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.bmw_connected_drive’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
opsdroid:

got build log for '/nix/store/6jgc01l56nangfh4sj1mxpasfqkcbq46-python3.10-opsdroid-0.25.0' from 'daemon'
When evaluating attribute ‘opsdroid’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/opsdroid/default.nix:30:
```
   |
30 |     description = "An open source chat-ops bot framework";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

parsedmarc:

got build log for '/nix/store/6yxx7whdyvjnz38n68wi2xpl03bx6f4z-python3.10-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
python310Packages.dependency-injector:

got build log for '/nix/store/r10qqcyrhv7x9s4s8qx4yq1f2lzrcz8i-python3.10-dependency-injector-4.35.3' from 'daemon'
When evaluating attribute ‘python310Packages.dependency-injector’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'six>=1.7.0,<=1.15.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/dependency-injector/default.nix:58:
```
   |
58 |     description = "Dependency injection microframework for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.flask-admin:

got build log for '/nix/store/lwmpsqb5791580kmlnsi0vvl9iaxy3fr-python3.10-flask-admin-1.6.0' from 'daemon'
When evaluating attribute ‘python310Packages.flask-admin’:
warning: unused-argument
Unused argument: `enum34`.
Near pkgs/development/python-modules/flask-admin/default.nix:8:3:
```
  |
8 | , enum34
  |   ^
```
python310Packages.matrix-nio:

got build log for '/nix/store/zz2wsyx1sqsn57g8crnbh6wjr01p3mrx-python3.10-matrix-nio-0.20.0' from 'daemon'
When evaluating attribute ‘python310Packages.matrix-nio’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'jsonschema = "^3.2.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/matrix-nio/default.nix:94:
```
   |
94 |     description = "A Python Matrix client library, designed according to sans I/O principles";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.pytelegrambotapi:

got build log for '/nix/store/n86k49r9v3dfn0n7mxb6sj65ziy9igw3-python3.10-pyTelegramBotAPI-4.7.0' from 'daemon'
When evaluating attribute ‘python310Packages.pytelegrambotapi’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:34:
```
   |
34 |     description = "A simple, but extensible Python implementation for the Telegram Bot API";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.slowapi:

got build log for '/nix/store/ysqhbnpcrfwnx84f7pb0xkdb4qhj8c2p-python3.10-slowapi-0.1.6' from 'daemon'
When evaluating attribute ‘python310Packages.slowapi’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'redis = "^3.4.1"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/slowapi/default.nix:66:
```
   |
66 |     description = "Python library for API rate limiting";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.ansible-core:

got build log for '/nix/store/n3d6ddr6rd884c8ldqa2xkypv2brkfsz-python3.9-ansible-core-2.14.0' from 'daemon'
When evaluating attribute ‘python39Packages.ansible-core’:
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/python-modules/ansible/core.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
python39Packages.ansible-later:

got build log for '/nix/store/aaiblav98pnbyx4xj23cz2cdls38a213-python3.9-ansible-later-2.0.23' from 'daemon'
When evaluating attribute ‘python39Packages.ansible-later’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'unidiff = "0.7.3"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/ansible-later/default.nix:85:
```
   |
85 |     description = "Best practice scanner for Ansible roles and playbooks";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'toolz = "0.11.2' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/ansible-later/default.nix:85:
```
   |
85 |     description = "Best practice scanner for Ansible roles and playbooks";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.dependency-injector:

got build log for '/nix/store/635wjdxr1pnwfqrclvfg9qyv8dcf3rf9-python3.9-dependency-injector-4.35.3' from 'daemon'
When evaluating attribute ‘python39Packages.dependency-injector’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'six>=1.7.0,<=1.15.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/dependency-injector/default.nix:58:
```
   |
58 |     description = "Dependency injection microframework for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.flask-admin:

got build log for '/nix/store/czfypnv48h1gqcr8igifmwl3cvh9v7if-python3.9-flask-admin-1.6.0' from 'daemon'
When evaluating attribute ‘python39Packages.flask-admin’:
warning: unused-argument
Unused argument: `enum34`.
Near pkgs/development/python-modules/flask-admin/default.nix:8:3:
```
  |
8 | , enum34
  |   ^
```
python39Packages.matrix-nio:

got build log for '/nix/store/w2vsrm55i6jk5lq89fy8mnh45xddqa3i-python3.9-matrix-nio-0.20.0' from 'daemon'
When evaluating attribute ‘python39Packages.matrix-nio’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'jsonschema = "^3.2.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/matrix-nio/default.nix:94:
```
   |
94 |     description = "A Python Matrix client library, designed according to sans I/O principles";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.parsedmarc:

got build log for '/nix/store/1qfk7kwhidvsdarj3666xdq68aqllgml-python3.9-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
python39Packages.pytelegrambotapi:

got build log for '/nix/store/lzhmrh2pk4hfbzijhz06s7w8s6h15qz5-python3.9-pyTelegramBotAPI-4.7.0' from 'daemon'
When evaluating attribute ‘python39Packages.pytelegrambotapi’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:34:
```
   |
34 |     description = "A simple, but extensible Python implementation for the Telegram Bot API";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.slowapi:

got build log for '/nix/store/aibwdbyds77vmgsy805p264zabg6w27l-python3.9-slowapi-0.1.6' from 'daemon'
When evaluating attribute ‘python39Packages.slowapi’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'redis = "^3.4.1"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/slowapi/default.nix:66:
```
   |
66 |     description = "Python library for API rate limiting";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

semgrep:

got build log for '/nix/store/rx96ahgc1f7j556h52n536b2l2f848cc-semgrep-0.112.1' from 'daemon'
When evaluating attribute ‘semgrep’:
warning: unused-argument
Unused argument: `lib`.
Near pkgs/tools/security/semgrep/default.nix:1:3:
```
  |
1 | { lib
  |   ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/tools/security/semgrep/default.nix:2:3:
```
  |
2 | , fetchFromGitHub
  |   ^
```
vorta:

got build log for '/nix/store/dl4sg52bv6nsrmjy6d0khld09akjyqy7-vorta-0.8.9' from 'daemon'
When evaluating attribute ‘vorta’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'setuptools_git' doesn't match anything in file 'setup.cfg'
Near pkgs/applications/backup/vorta/default.nix:90:
```
   |
90 |     description = "Desktop Backup Client for Borg";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pytest-runner' doesn't match anything in file 'setup.cfg'
Near pkgs/applications/backup/vorta/default.nix:90:
```
   |
90 |     description = "Desktop Backup Client for Borg";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
