From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hidapi: 0.11.2 -> 0.12.0.post2
Date: Thu, 09 Jun 2022 01:38:56 +0000
Message-ID: <176870.c1150579389@nixpkgs.nixlore.dev>
In-Reply-To: <176870@nixpkgs.nixlore.dev>
References: <176870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176870#issuecomment-1150579389
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 176870` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- liquidctl
- python310Packages.liquidctl
- python39Packages.liquidctl

  3 packages failed to build:

- electrum-grs
- onlykey-agent
- onlykey-cli

  30 packages built:

- cm-rgb
- electron-cash
- electrum
- electrum-ltc
- hwi (python39Packages.hwi)
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- python310Packages.bitbox02
- python310Packages.btchip
- python310Packages.ckcc-protocol
- python310Packages.hidapi
- python310Packages.hwi
- python310Packages.keepkey
- python310Packages.keepkey_agent
- python310Packages.ledger_agent
- python310Packages.ledgerblue
- python310Packages.ledgerwallet
- python310Packages.python-u2flib-host
- python310Packages.trezor
- python310Packages.trezor_agent
- python39Packages.bitbox02
- python39Packages.btchip
- python39Packages.ckcc-protocol
- python39Packages.hidapi
- python39Packages.keepkey
- python39Packages.ledgerblue
- python39Packages.ledgerwallet
- python39Packages.python-u2flib-host
- trezorctl (python39Packages.trezor)
- trezor_agent (python39Packages.trezor_agent)
```
error: builder for '/nix/store/rq00r3gsk0vcmkjnrmbyzsfxxkld48xl-python3.9-onlykey-solo-python-0.0.28.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 850, in exec_module
       >   File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
       >   File "/nix/store/l4s5zl0zw5q57v0p50dic1g0kka9ij1c-python3.9-onlykey-solo-python-0.0.28/lib/python3.9/site-packages/solo/__init__.py", line 15, in <module>
       >     from . import client, commands, dfu, helpers, operations
       >   File "/nix/store/l4s5zl0zw5q57v0p50dic1g0kka9ij1c-python3.9-onlykey-solo-python-0.0.28/lib/python3.9/site-packages/solo/client.py", line 16, in <module>
       >     from .devices import solo_v1
       >   File "/nix/store/l4s5zl0zw5q57v0p50dic1g0kka9ij1c-python3.9-onlykey-solo-python-0.0.28/lib/python3.9/site-packages/solo/devices/solo_v1.py", line 11, in <module>
       >     from fido2.ctap1 import CTAP1
       > ImportError: cannot import name 'CTAP1' from 'fido2.ctap1' (/nix/store/0597vh6r7isqqy8mgjq8zbn2zm7bc2bg-python3.9-fido2-1.0.0/lib/python3.9/site-packages/fido2/ctap1.py)
       For full logs, run 'nix log /nix/store/rq00r3gsk0vcmkjnrmbyzsfxxkld48xl-python3.9-onlykey-solo-python-0.0.28.drv'.
error: 1 dependencies of derivation '/nix/store/avjng3kqkhb50cfvixg7hhjh66n4ljm0-onlykey-cli-1.2.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dz97lszccq4kb5rjxryalzpwg95i5jsv-onlykey-agent-1.1.13.drv' failed to build
error: builder for '/nix/store/bcwh590rym9i1j0vngs2ayfigg7lcwrv-electrum-grs-4.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: certifi in /nix/store/2nb0jhv5zgbi5707nsaxl14dzqgf8f9c-python3.9-certifi-2021.10.08/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (2021.10.8)
       > Requirement already satisfied: dnspython>=2.0 in /nix/store/5n9m9j9j5vfi9qm4n3f6d78qm2nrnyqp-python3.9-dnspython-2.2.1/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (2.2.1)
       > Requirement already satisfied: protobuf>=3.12 in /nix/store/7gldzb26ivbzf0k5z8zif6ym6ai6pcjl-python3.9-protobuf-3.19.4/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (3.19.4)
       > Requirement already satisfied: aiorpcx<0.23,>=0.22.0 in /nix/store/bgrnr3rfs9623q9m1wmba8yzwvw9z84l-python3.9-aiorpcx-0.22.1/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (0.22.1)
       > Requirement already satisfied: qdarkstyle>=2.7 in /nix/store/xiryfz0hfnnjpvis4hz59wsmvrk89l42-python3.9-qdarkstyle-3.0.3/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (3.0.3)
       > Requirement already satisfied: bitstring in /nix/store/1hx01dffbgxv492i76b3x503b129iqfb-python3.9-bitstring-3.1.9/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (3.1.9)
       > Requirement already satisfied: qrcode in /nix/store/1jba82xzcf8107rxv04d0ywvnfjdqy54-python3.9-qrcode-7.3.1/lib/python3.9/site-packages (from Electrum-grs==4.2.0) (7.3.1)
       > ERROR: Could not find a version that satisfies the requirement groestlcoin-hash==1.0.1 (from electrum-grs) (from versions: none)
       > ERROR: No matching distribution found for groestlcoin-hash==1.0.1
       >
       For full logs, run 'nix log /nix/store/bcwh590rym9i1j0vngs2ayfigg7lcwrv-electrum-grs-4.2.0.drv'.
error: 3 dependencies of derivation '/nix/store/7jfzrznjimkdmfbhmi1yxfq5f071p3vg-review-shell.drv' failed to build
```
