From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.autobahn: 22.7.1 -> 23.6.2
Date: Wed, 05 Jul 2023 21:14:34 +0000
Message-ID: <241713.c1622522359@nixpkgs.nixlore.dev>
In-Reply-To: <241713@nixpkgs.nixlore.dev>
References: <241713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241713#issuecomment-1622522359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 241713` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

51 packages built:

- baserow
- baserow.dist
- buildbot
- buildbot-full
- buildbot-ui
- buildbot-worker
- buildbot-worker.dist
- buildbot.dist
- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python310Packages.magic-wormhole)
- magic-wormhole.dist (python310Packages.magic-wormhole.dist)
- paperless-ngx
- python310Packages.autobahn
- python310Packages.autobahn.dist
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.channels-redis.dist
- python310Packages.channels.dist
- python310Packages.daphne
- python310Packages.daphne.dist
- python310Packages.labgrid
- python310Packages.labgrid.dist
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-mailbox-server.dist
- python310Packages.magic-wormhole-transit-relay
- python310Packages.magic-wormhole-transit-relay.dist
- python310Packages.strawberry-graphql
- python310Packages.strawberry-graphql.dist
- python311Packages.autobahn
- python311Packages.autobahn.dist
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.channels-redis.dist
- python311Packages.channels.dist
- python311Packages.daphne
- python311Packages.daphne.dist
- python311Packages.labgrid
- python311Packages.labgrid.dist
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.magic-wormhole.dist
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

buildbot.dist:

got build log for '/nix/store/216v29cfashd7vki9nl3jsrqdmxssy7n-buildbot-3.8.0-dist' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/216v29cfashd7vki9nl3jsrqdmxssy7n-buildbot-3.8.0-dist' from 'daemon'
When evaluating attribute ‘buildbot.dist’:
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:3:3:
```
  |
3 | , buildPythonPackage
  |   ^
```
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:36:3:
```
   |
36 | , callPackage
   |   ^
```
buildbot-full:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/ar798a95hc1nf96lvk06p01a0nyxba92-buildbot-with-plugins-3.8.0' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/ar798a95hc1nf96lvk06p01a0nyxba92-buildbot-with-plugins-3.8.0' from 'daemon'
When evaluating attribute ‘buildbot-full’:
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:3:3:
```
  |
3 | , buildPythonPackage
  |   ^
```
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:36:3:
```
   |
36 | , callPackage
   |   ^
```
buildbot:

got build log for '/nix/store/pq5ls4nw741fpy6kw8z2nkkfjwa9xc1h-buildbot-3.8.0' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/pq5ls4nw741fpy6kw8z2nkkfjwa9xc1h-buildbot-3.8.0' from 'daemon'
When evaluating attribute ‘buildbot’:
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:3:3:
```
  |
3 | , buildPythonPackage
  |   ^
```
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:36:3:
```
   |
36 | , callPackage
   |   ^
```
buildbot-ui:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/fknikxqkpbwd2lkn9wyy1d3bmww74vnq-buildbot-with-plugins-3.8.0' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/fknikxqkpbwd2lkn9wyy1d3bmww74vnq-buildbot-with-plugins-3.8.0' from 'daemon'
When evaluating attribute ‘buildbot-ui’:
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:3:3:
```
  |
3 | , buildPythonPackage
  |   ^
```
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/tools/continuous-integration/buildbot/master.nix:36:3:
```
   |
36 | , callPackage
   |   ^
```
python310Packages.autobahn.dist:

got build log for '/nix/store/6xclsmdj2nj0j909jbxd4ib0mqv4ph5l-python3.10-autobahn-23.6.2-dist' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/6xclsmdj2nj0j909jbxd4ib0mqv4ph5l-python3.10-autobahn-23.6.2-dist' from 'daemon'
When evaluating attribute ‘python310Packages.autobahn.dist’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:13:3:
```
   |
13 | , eth-account
   |   ^
```
python310Packages.autobahn:

got build log for '/nix/store/a1a3hri6mrxl1ljmm8dmmw6mxyl8f8im-python3.10-autobahn-23.6.2' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/a1a3hri6mrxl1ljmm8dmmw6mxyl8f8im-python3.10-autobahn-23.6.2' from 'daemon'
When evaluating attribute ‘python310Packages.autobahn’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:13:3:
```
   |
13 | , eth-account
   |   ^
```
python310Packages.daphne.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python310Packages.daphne:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python310Packages.magic-wormhole-mailbox-server.dist:

got build log for '/nix/store/gl5wkqzs947j66xl323bdshwvsflfqzg-python3.10-magic-wormhole-mailbox-server-0.4.1-dist' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/gl5wkqzs947j66xl323bdshwvsflfqzg-python3.10-magic-wormhole-mailbox-server-0.4.1-dist' from 'daemon'
When evaluating attribute ‘python310Packages.magic-wormhole-mailbox-server.dist’:
warning: unused-argument
Unused argument: `pyopenssl`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:8:3:
```
  |
8 | , pyopenssl
  |   ^
```
warning: unused-argument
Unused argument: `service-identity`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:9:3:
```
  |
9 | , service-identity
  |   ^
```
python310Packages.magic-wormhole-mailbox-server:

got build log for '/nix/store/63acaiska5p3xm0ww5gf52yyvq4b1a2m-python3.10-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/63acaiska5p3xm0ww5gf52yyvq4b1a2m-python3.10-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
When evaluating attribute ‘python310Packages.magic-wormhole-mailbox-server’:
warning: unused-argument
Unused argument: `pyopenssl`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:8:3:
```
  |
8 | , pyopenssl
  |   ^
```
warning: unused-argument
Unused argument: `service-identity`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:9:3:
```
  |
9 | , service-identity
  |   ^
```
python311Packages.autobahn.dist:

got build log for '/nix/store/1n1ayf8sq91mh0lbnrm6q0c92apnx1fm-python3.11-autobahn-23.6.2-dist' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/1n1ayf8sq91mh0lbnrm6q0c92apnx1fm-python3.11-autobahn-23.6.2-dist' from 'daemon'
When evaluating attribute ‘python311Packages.autobahn.dist’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:13:3:
```
   |
13 | , eth-account
   |   ^
```
python311Packages.autobahn:

got build log for '/nix/store/ajldgjg9z5izwm700j7fys0mcyi0w8fw-python3.11-autobahn-23.6.2' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/ajldgjg9z5izwm700j7fys0mcyi0w8fw-python3.11-autobahn-23.6.2' from 'daemon'
When evaluating attribute ‘python311Packages.autobahn’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:13:3:
```
   |
13 | , eth-account
   |   ^
```
python311Packages.daphne.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.daphne:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.magic-wormhole-mailbox-server.dist:

got build log for '/nix/store/dyp8d4y8spgawhi7vga4h5hwhpvn99i6-python3.11-magic-wormhole-mailbox-server-0.4.1-dist' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/dyp8d4y8spgawhi7vga4h5hwhpvn99i6-python3.11-magic-wormhole-mailbox-server-0.4.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.magic-wormhole-mailbox-server.dist’:
warning: unused-argument
Unused argument: `pyopenssl`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:8:3:
```
  |
8 | , pyopenssl
  |   ^
```
warning: unused-argument
Unused argument: `service-identity`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:9:3:
```
  |
9 | , service-identity
  |   ^
```
python311Packages.magic-wormhole-mailbox-server:

got build log for '/nix/store/wilmllb2fqpn2zclv34l6qxq286ylgjm-python3.11-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
warning: 'https://hydra.supersandro.de' does not appear to be a binary cache
got build log for '/nix/store/wilmllb2fqpn2zclv34l6qxq286ylgjm-python3.11-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
When evaluating attribute ‘python311Packages.magic-wormhole-mailbox-server’:
warning: unused-argument
Unused argument: `pyopenssl`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:8:3:
```
  |
8 | , pyopenssl
  |   ^
```
warning: unused-argument
Unused argument: `service-identity`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:9:3:
```
  |
9 | , service-identity
  |   ^
```
