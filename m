From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.39.3.0 -> 3.39.4.0
Date: Sun, 30 Oct 2022 15:57:33 +0000
Message-ID: <198654.c1296290173@nixpkgs.nixlore.dev>
In-Reply-To: <198654@nixpkgs.nixlore.dev>
References: <198654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198654#issuecomment-1296290173
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198654` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- pgadmin
- python310Packages.pytest-ansible
- python39Packages.pytest-ansible

  1 package failed to build and already failed to build on hydra master:

- etesync-dav: log was empty

86 packages built:

- ansible
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_13 (python310Packages.ansible-core)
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

ansible_2_13:

got build log for '/nix/store/sa2kmpisbpzyxyxzjsk19q9k2fqml05d-python3.10-ansible-core-2.13.5' from 'daemon'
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

got build log for '/nix/store/h0xl8l8387dp9lizskmf9da0yc83s9v9-python3.10-ansible-later-2.0.22' from 'daemon'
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

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

Using CC=cc, CXX=c++, AR=ar or LD=cc prevents cross compiling.
Please use ``CC=${stdenv.cc.targetPrefix}cc``, ``CXX=${stdenv.cc.targetPrefix}c++``, ``AR=${stdenv.cc.targetPrefix}ar`` or ``LD=${stdenv.cc.targetPrefix}cc``.

got build log for '/nix/store/b8y79arwyqgs4j8b7b0q3kbald3id977-python3.10-ansible-core-2.12.6' from 'daemon'
When evaluating attribute ‘ansible’:
warning: unused-argument
Unused argument: `lib`.
Near pkgs/top-level/all-packages.nix:36653:18:
```
      |
36653 |   pkgsModule = { lib, options, ... }: {
      |                  ^
```
gwe:

got build log for '/nix/store/w2pia1d6y0p4zb52fz3mb17ssb5yp3an-gwe-0.15.5' from 'daemon'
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

got build log for '/nix/store/bxzzc0nl0jq2b8k5as0sgl450vabgvb6-homeassistant-test-bmw_connected_drive-2022.10.5' from 'daemon'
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

got build log for '/nix/store/19hl8k5b9xh451mhidd0k0zbm20blalr-python3.10-opsdroid-0.25.0' from 'daemon'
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

got build log for '/nix/store/zlfdpg3i72zma887sk977lh2amrvzgpi-python3.10-parsedmarc-8.2.0' from 'daemon'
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

got build log for '/nix/store/9kzlnd0pii4x7qncrq5dlxrbbz8qvd5w-python3.10-dependency-injector-4.35.3' from 'daemon'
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

python310Packages.fastapi-mail:

got build log for '/nix/store/a1vq5ffbjzli43cfdh95pp0292rb4wkh-python3.10-fastapi-mail-1.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.fastapi-mail’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'fastapi = "^0.75.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx = "^0.22.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.flask-admin:

got build log for '/nix/store/yc39nhxsn20vhvmg368qksypbm7pzbnl-python3.10-flask-admin-1.6.0' from 'daemon'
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

got build log for '/nix/store/vyh5wpi4hi7vl93xjjn3zby0qffh2y6g-python3.10-matrix-nio-0.20.0' from 'daemon'
When evaluating attribute ‘python310Packages.matrix-nio’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'jsonschema = "^3.2.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/matrix-nio/default.nix:95:
```
   |
95 |     description = "A Python Matrix client library, designed according to sans I/O principles";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.slowapi:

got build log for '/nix/store/z98pb9dq2jw7as8bcb3sh2zk0igl0730-python3.10-slowapi-0.1.6' from 'daemon'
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

got build log for '/nix/store/hk7cvq704jikyv64j7xmkqmg3m61xrp2-python3.9-ansible-core-2.13.5' from 'daemon'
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

got build log for '/nix/store/cr0g3zz72hpcp4hmk3z8b22yzkcvn299-python3.9-ansible-later-2.0.22' from 'daemon'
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

got build log for '/nix/store/38c5nmd300hi0w4gh1zn5iry60pv36fh-python3.9-dependency-injector-4.35.3' from 'daemon'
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

python39Packages.fastapi-mail:

got build log for '/nix/store/jr25si0g3f6b5rpmk0vhci2l5y96gwq8-python3.9-fastapi-mail-1.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.fastapi-mail’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'fastapi = "^0.75.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx = "^0.22.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.flask-admin:

got build log for '/nix/store/zd9177s60bhxvrfxx9fpcwnc9h3zpcdm-python3.9-flask-admin-1.6.0' from 'daemon'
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

got build log for '/nix/store/88qkvgz88rmhc6v6ycs2sjrbadmj5v3w-python3.9-matrix-nio-0.20.0' from 'daemon'
When evaluating attribute ‘python39Packages.matrix-nio’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'jsonschema = "^3.2.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/matrix-nio/default.nix:95:
```
   |
95 |     description = "A Python Matrix client library, designed according to sans I/O principles";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.parsedmarc:

got build log for '/nix/store/sjsw67scmjwv5s34r5ajmf4511qdprwn-python3.9-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
python39Packages.slowapi:

got build log for '/nix/store/w9h7zna1i43j4svk3lknfp68sxm8qvy9-python3.9-slowapi-0.1.6' from 'daemon'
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

got build log for '/nix/store/z4vn7dlrj5ph0nz8s58z7bcc5dhcnndy-semgrep-0.112.1' from 'daemon'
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

got build log for '/nix/store/zfcz8677kgq6c5nyxmnw5l066rnmknpk-vorta-0.8.7' from 'daemon'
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
