From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hidapi: fix build on darwin
Date: Sat, 08 May 2021 09:47:30 +0000
Message-ID: <122164.c835252753@nixpkgs.nixlore.dev>
In-Reply-To: <122164@nixpkgs.nixlore.dev>
References: <122164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122164#issuecomment-835252753
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122164` at dc9c7953 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- plover.stable

  4 packages failed to build:

- liquidctl <https://gist.github.com/546cf50bf6bd09538695116a209ce776> (python38Packages.liquidctl)
- python38Packages.ledgerwallet <https://gist.github.com/92727c16ba73d3b6fc31fec65526315e>
- python39Packages.ledgerwallet <https://gist.github.com/017b804d7077ca5e2be54a9e4e8032fb>
- python39Packages.liquidctl <https://gist.github.com/a750fcfe315e5d6cf4d31e5d8a0bfd49>

  2 packages skipped due to time constraints:

- electrum
- electrum-ltc

  27 packages built successfully:

- cm-rgb
- electron-cash
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- onlykey-cli
- python38Packages.bitbox02
- python38Packages.btchip
- python38Packages.ckcc-protocol
- python38Packages.hidapi
- python38Packages.keepkey
- python38Packages.ledgerblue
- python38Packages.python-u2flib-host
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.bitbox02
- python39Packages.btchip
- python39Packages.ckcc-protocol
- python39Packages.hidapi
- python39Packages.hwi
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.ledger_agent
- python39Packages.ledgerblue
- python39Packages.python-u2flib-host
- python39Packages.trezor
- python39Packages.trezor_agent

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122164` at dc9c7953 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- plover.stable

  4 packages failed to build:

- liquidctl <https://gist.github.com/027aa13304c9f30a61577bf1af690fce> (python38Packages.liquidctl)
- python38Packages.ledgerwallet <https://gist.github.com/11dd30be259b43b4b73e01f6f28ac200>
- python39Packages.ledgerwallet <https://gist.github.com/7b25f85b2dc046d6de050926260793a4>
- python39Packages.liquidctl <https://gist.github.com/3e0a771e820cef96811b7652954686e3>

  2 packages skipped due to time constraints:

- electrum
- electrum-ltc

  27 packages built successfully:

- cm-rgb
- electron-cash
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- onlykey-cli
- python38Packages.bitbox02
- python38Packages.btchip
- python38Packages.ckcc-protocol
- python38Packages.hidapi
- python38Packages.keepkey
- python38Packages.ledgerblue
- python38Packages.python-u2flib-host
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.bitbox02
- python39Packages.btchip
- python39Packages.ckcc-protocol
- python39Packages.hidapi
- python39Packages.hwi
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.ledger_agent
- python39Packages.ledgerblue
- python39Packages.python-u2flib-host
- python39Packages.trezor
- python39Packages.trezor_agent

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
