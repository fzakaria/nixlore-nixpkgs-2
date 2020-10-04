From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] pythonPackages.hidapi: fix build on darwin
Date: Sun, 04 Oct 2020 20:15:39 +0000
Message-ID: <99543.r501655791@nixpkgs.nixlore.dev>
In-Reply-To: <99543@nixpkgs.nixlore.dev>
References: <99543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99543#pullrequestreview-501655791
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

WFM, some reverse dependencies still broken as expected.

macOS 10.14:

Result of `nixpkgs-review pr 99543` [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- electrum
- hwi
- keepkey_agent
- python37Packages.hwi
- python37Packages.keepkey
- python37Packages.keepkey_agent
- python37Packages.trezor
- python37Packages.trezor_agent
- python38Packages.hwi
- python38Packages.keepkey
- python38Packages.keepkey_agent
- python38Packages.trezor
- python38Packages.trezor_agent
- trezor_agent

  2 packages failed to build:

- plover.stable
- python27Packages.ledgerblue

  16 packages built:

- cm-rgb
- ledger_agent (python38Packages.ledger_agent)
- python27Packages.btchip
- python27Packages.hidapi
- python27Packages.python-u2flib-host
- python37Packages.btchip
- python37Packages.ckcc-protocol
- python37Packages.hidapi
- python37Packages.ledger_agent
- python37Packages.ledgerblue
- python37Packages.python-u2flib-host
- python38Packages.btchip
- python38Packages.ckcc-protocol
- python38Packages.hidapi
- python38Packages.ledgerblue
- python38Packages.python-u2flib-host

non-NixOS Linux:

Result of `nixpkgs-review pr 99478` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python27Packages.ledgerblue

  29 packages built:

- cm-rgb
- electron-cash
- electrum
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- plover.stable
- python27Packages.btchip
- python27Packages.hidapi
- python27Packages.python-u2flib-host
- python37Packages.btchip
- python37Packages.ckcc-protocol
- python37Packages.hidapi
- python37Packages.hwi
- python37Packages.keepkey
- python37Packages.keepkey_agent
- python37Packages.ledger_agent
- python37Packages.ledgerblue
- python37Packages.python-u2flib-host
- python37Packages.trezor
- python37Packages.trezor_agent
- python38Packages.btchip
- python38Packages.ckcc-protocol
- python38Packages.hidapi
- python38Packages.keepkey
- python38Packages.ledgerblue
- python38Packages.python-u2flib-host
- python38Packages.trezor
- trezor_agent (python38Packages.trezor_agent)

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
