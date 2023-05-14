From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.base58: avoid dependency on pytest-benchmark
Date: Sun, 14 May 2023 18:28:45 +0000
Message-ID: <231258.c1546969690@nixpkgs.nixlore.dev>
In-Reply-To: <231258@nixpkgs.nixlore.dev>
References: <231258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231258#issuecomment-1546969690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 231258` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- zeronet

  4 packages failed to build and are new build failures:

- python310Packages.strawberry-graphql: plain log <https://termbin.com/218a>
- python310Packages.strawberry-graphql.dist: plain log <https://termbin.com/jzjm>
- python311Packages.strawberry-graphql: plain log <https://termbin.com/tbis>
- python311Packages.strawberry-graphql.dist: plain log <https://termbin.com/94mp9>

98 packages built:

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
- hwi (python310Packages.hwi)
- hwi.dist (python310Packages.hwi.dist)
- magic-wormhole (python310Packages.magic-wormhole)
- magic-wormhole.dist (python310Packages.magic-wormhole.dist)
- paperless-ngx
- python310Packages.autobahn
- python310Packages.autobahn.dist
- python310Packages.base58
- python310Packages.base58.dist
- python310Packages.bitbox02
- python310Packages.bitbox02.dist
- python310Packages.bitcoin-utils-fork-minimal
- python310Packages.bitcoin-utils-fork-minimal.dist
- python310Packages.block-io
- python310Packages.block-io.dist
- python310Packages.cairo-lang
- python310Packages.cairo-lang.dist
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.channels-redis.dist
- python310Packages.channels.dist
- python310Packages.daphne
- python310Packages.daphne.dist
- python310Packages.ipfshttpclient
- python310Packages.ipfshttpclient.dist
- python310Packages.labgrid
- python310Packages.labgrid.dist
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-mailbox-server.dist
- python310Packages.magic-wormhole-transit-relay
- python310Packages.magic-wormhole-transit-relay.dist
- python310Packages.py-cid
- python310Packages.py-cid.dist
- python310Packages.py-multiaddr
- python310Packages.py-multiaddr.dist
- python310Packages.py-multihash
- python310Packages.py-multihash.dist
- python310Packages.pytest-cid
- python310Packages.pytest-cid.dist
- python310Packages.web3
- python310Packages.web3.dist
- python311Packages.autobahn
- python311Packages.autobahn.dist
- python311Packages.base58
- python311Packages.base58.dist
- python311Packages.bitbox02
- python311Packages.bitbox02.dist
- python311Packages.bitcoin-utils-fork-minimal
- python311Packages.bitcoin-utils-fork-minimal.dist
- python311Packages.block-io
- python311Packages.block-io.dist
- python311Packages.cairo-lang
- python311Packages.cairo-lang.dist
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.channels-redis.dist
- python311Packages.channels.dist
- python311Packages.daphne
- python311Packages.daphne.dist
- python311Packages.hwi
- python311Packages.hwi.dist
- python311Packages.ipfshttpclient
- python311Packages.ipfshttpclient.dist
- python311Packages.labgrid
- python311Packages.labgrid.dist
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.magic-wormhole.dist
- python311Packages.py-cid
- python311Packages.py-cid.dist
- python311Packages.py-multiaddr
- python311Packages.py-multiaddr.dist
- python311Packages.py-multihash
- python311Packages.py-multihash.dist
- python311Packages.pytest-cid
- python311Packages.pytest-cid.dist
- python311Packages.web3
- python311Packages.web3.dist
- sparrow
- sparrow-unwrapped
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- zeronet-conservancy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

buildbot.dist:

got build log for '/nix/store/ccyfspl2qj9lmd1djf31pfgzck3yq9aq-buildbot-3.8.0-dist' from 'daemon'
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

got build log for '/nix/store/sgqfnxy53ll803lwxk2qlyjx436nrbhw-buildbot-with-plugins-3.8.0' from 'daemon'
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

got build log for '/nix/store/4652qiwlwnds54zd3fdgyv7lzi2fc8yh-buildbot-3.8.0' from 'daemon'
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

got build log for '/nix/store/gmw996r00cj0hkax488mz83lx9akp6l2-buildbot-with-plugins-3.8.0' from 'daemon'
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
hwi.dist:

got build log for '/nix/store/f8yq9wlaww6z48ixpcw3jyd2ipi287zi-python3.10-hwi-2.2.1-dist' from 'daemon'
When evaluating attribute ‘hwi.dist’:
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/hwi/default.nix:13:3:
```
   |
13 | , pythonOlder
   |   ^
```
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'typing-extensions>=3.7,<4.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/hwi/default.nix:57:
```
   |
57 |     description = "Bitcoin Hardware Wallet Interface";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

hwi:

got build log for '/nix/store/gpsxxs4bln1a802nllzvs89fwpdy5rfs-python3.10-hwi-2.2.1' from 'daemon'
When evaluating attribute ‘hwi’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'typing-extensions>=3.7,<4.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/hwi/default.nix:57:
```
   |
57 |     description = "Bitcoin Hardware Wallet Interface";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/hwi/default.nix:13:3:
```
   |
13 | , pythonOlder
   |   ^
```
python310Packages.autobahn.dist:

got build log for '/nix/store/jcbz3m7lc9dbxbwh2fk8bhgsjilmdzgs-python3.10-autobahn-22.7.1-dist' from 'daemon'
When evaluating attribute ‘python310Packages.autobahn.dist’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:14:3:
```
   |
14 | , eth-account
   |   ^
```
python310Packages.autobahn:

got build log for '/nix/store/0vigz70lxf3mg5slxcrvgypcydcsc0w0-python3.10-autobahn-22.7.1' from 'daemon'
When evaluating attribute ‘python310Packages.autobahn’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:14:3:
```
   |
14 | , eth-account
   |   ^
```
python310Packages.bitcoin-utils-fork-minimal.dist:

got build log for '/nix/store/cxs4p8nhw04s588mjwfsh5cy0lrcyrq9-python3.10-bitcoin-utils-fork-minimal-0.4.11.6-dist' from 'daemon'
When evaluating attribute ‘python310Packages.bitcoin-utils-fork-minimal.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sympy==1.3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ecdsa==0.17.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.bitcoin-utils-fork-minimal:

got build log for '/nix/store/4qsfdpk96b712wvkg62a62jffk5ffzzp-python3.10-bitcoin-utils-fork-minimal-0.4.11.6' from 'daemon'
When evaluating attribute ‘python310Packages.bitcoin-utils-fork-minimal’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sympy==1.3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ecdsa==0.17.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.block-io.dist:

got build log for '/nix/store/alp23nbh00w5wpn0i4n6sbdh37jwq9vh-python3.10-block-io-2.0.6-dist' from 'daemon'
When evaluating attribute ‘python310Packages.block-io.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/block-io/default.nix:46:
```
   |
46 |     description = "Integrate Bitcoin, Dogecoin and Litecoin in your Python applications using block.io";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.block-io:

got build log for '/nix/store/wziwd2njhdvhpi17jv41k1a64xcvplls-python3.10-block-io-2.0.6' from 'daemon'
When evaluating attribute ‘python310Packages.block-io’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/block-io/default.nix:46:
```
   |
46 |     description = "Integrate Bitcoin, Dogecoin and Litecoin in your Python applications using block.io";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.cairo-lang.dist:

got build log for '/nix/store/3kcc4majxrk9r7lxif51lxwi0f5y3v00-python3.10-cairo-lang-0.10.1-dist' from 'daemon'
When evaluating attribute ‘python310Packages.cairo-lang.dist’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python310Packages.cairo-lang:

got build log for '/nix/store/xz958d9bm8m0wy93zn53sa6fv73bgffy-python3.10-cairo-lang-0.10.1' from 'daemon'
When evaluating attribute ‘python310Packages.cairo-lang’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python310Packages.daphne.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python310Packages.daphne:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python310Packages.magic-wormhole-mailbox-server.dist:

got build log for '/nix/store/ydmdld0wkyspzx7czcdkslqsrlf4mnfz-python3.10-magic-wormhole-mailbox-server-0.4.1-dist' from 'daemon'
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

got build log for '/nix/store/q5mxc8w1kwjb2jqxy0q6yasggy1bjylm-python3.10-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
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
python310Packages.strawberry-graphql.dist:

warning: unused-argument
Unused argument: `backports-cached-property`.
Near pkgs/development/python-modules/strawberry-graphql/default.nix:4:3:
```
  |
4 | , backports-cached-property
  |   ^
```
python310Packages.strawberry-graphql:

warning: unused-argument
Unused argument: `backports-cached-property`.
Near pkgs/development/python-modules/strawberry-graphql/default.nix:4:3:
```
  |
4 | , backports-cached-property
  |   ^
```
python310Packages.web3.dist:

got build log for '/nix/store/cibip1r6wb738gapwxzrk8390xpxzy68-python3.10-web3-6.3.0-dist' from 'daemon'
When evaluating attribute ‘python310Packages.web3.dist’:
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/web3/default.nix:21:3:
```
   |
21 | , pytestCheckHook
   |   ^
```
python310Packages.web3:

got build log for '/nix/store/a290p0c5n79izps63b1zzji8zslvvcp6-python3.10-web3-6.3.0' from 'daemon'
When evaluating attribute ‘python310Packages.web3’:
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/web3/default.nix:21:3:
```
   |
21 | , pytestCheckHook
   |   ^
```
python311Packages.autobahn.dist:

got build log for '/nix/store/jy3v3mh90jf0z6hpcqkzsi9idqa9r9s9-python3.11-autobahn-22.7.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.autobahn.dist’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:14:3:
```
   |
14 | , eth-account
   |   ^
```
python311Packages.autobahn:

got build log for '/nix/store/0ivh62wiprfy54raz1nfasnq5h1hkwyl-python3.11-autobahn-22.7.1' from 'daemon'
When evaluating attribute ‘python311Packages.autobahn’:
warning: unused-argument
Unused argument: `eth-account`.
Near pkgs/development/python-modules/autobahn/default.nix:14:3:
```
   |
14 | , eth-account
   |   ^
```
python311Packages.bitcoin-utils-fork-minimal.dist:

got build log for '/nix/store/j71257aimhzkiqlwmdhlxhz7jh6xsxnw-python3.11-bitcoin-utils-fork-minimal-0.4.11.6-dist' from 'daemon'
When evaluating attribute ‘python311Packages.bitcoin-utils-fork-minimal.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sympy==1.3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ecdsa==0.17.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python311Packages.bitcoin-utils-fork-minimal:

got build log for '/nix/store/658zafbrvxdkvni552wxjvfw26drvg73-python3.11-bitcoin-utils-fork-minimal-0.4.11.6' from 'daemon'
When evaluating attribute ‘python311Packages.bitcoin-utils-fork-minimal’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sympy==1.3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ecdsa==0.17.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/bitcoin-utils-fork-minimal/default.nix:40:
```
   |
40 |     description = "Bitcoin utility functions";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python311Packages.block-io.dist:

got build log for '/nix/store/xwnxih1b1ickr6y12sy0bdl35psn5pm8-python3.11-block-io-2.0.6-dist' from 'daemon'
When evaluating attribute ‘python311Packages.block-io.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/block-io/default.nix:46:
```
   |
46 |     description = "Integrate Bitcoin, Dogecoin and Litecoin in your Python applications using block.io";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python311Packages.block-io:

got build log for '/nix/store/qz0ship0j3l6pd9j6jy4izyj768wbvbf-python3.11-block-io-2.0.6' from 'daemon'
When evaluating attribute ‘python311Packages.block-io’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'base58==2.1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/block-io/default.nix:46:
```
   |
46 |     description = "Integrate Bitcoin, Dogecoin and Litecoin in your Python applications using block.io";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python311Packages.cairo-lang.dist:

got build log for '/nix/store/pq7v0jcikfa6c8d0kx07afzzij1q5lnb-python3.11-cairo-lang-0.10.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.cairo-lang.dist’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python311Packages.cairo-lang:

got build log for '/nix/store/xlh3112v9mms7s6g29kfda9pr42xy7m5-python3.11-cairo-lang-0.10.1' from 'daemon'
When evaluating attribute ‘python311Packages.cairo-lang’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python311Packages.daphne.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.daphne:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

python311Packages.hwi.dist:

got build log for '/nix/store/23pfhf40l7aprkcd9i22g8x2igkjb2g5-python3.11-hwi-2.2.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.hwi.dist’:
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/hwi/default.nix:13:3:
```
   |
13 | , pythonOlder
   |   ^
```
python311Packages.hwi:

got build log for '/nix/store/jl2lb7wf42agx4vpmrqq7mrwp02w9nf2-python3.11-hwi-2.2.1' from 'daemon'
When evaluating attribute ‘python311Packages.hwi’:
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/hwi/default.nix:13:3:
```
   |
13 | , pythonOlder
   |   ^
```
python311Packages.magic-wormhole-mailbox-server.dist:

got build log for '/nix/store/xz3arvrpxzns6rxy8zdzni6dli22pbzw-python3.11-magic-wormhole-mailbox-server-0.4.1-dist' from 'daemon'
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

got build log for '/nix/store/sag452kkyigrln40233634mx3r3qmd3c-python3.11-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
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
python311Packages.strawberry-graphql.dist:

warning: unused-argument
Unused argument: `backports-cached-property`.
Near pkgs/development/python-modules/strawberry-graphql/default.nix:4:3:
```
  |
4 | , backports-cached-property
  |   ^
```
python311Packages.strawberry-graphql:

warning: unused-argument
Unused argument: `backports-cached-property`.
Near pkgs/development/python-modules/strawberry-graphql/default.nix:4:3:
```
  |
4 | , backports-cached-property
  |   ^
```
python311Packages.web3.dist:

got build log for '/nix/store/i0zsdsq895ygdd0f93ih6bw6znk2zjzp-python3.11-web3-6.3.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.web3.dist’:
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/web3/default.nix:21:3:
```
   |
21 | , pytestCheckHook
   |   ^
```
python311Packages.web3:

got build log for '/nix/store/gdilqwy9f9rkysyywnsdm978qp0bklh2-python3.11-web3-6.3.0' from 'daemon'
When evaluating attribute ‘python311Packages.web3’:
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/web3/default.nix:21:3:
```
   |
21 | , pytestCheckHook
   |   ^
```
