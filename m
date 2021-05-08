From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hidapi: fix build on darwin
Date: Sat, 08 May 2021 17:31:46 +0000
Message-ID: <122164.r655009167@nixpkgs.nixlore.dev>
In-Reply-To: <122164@nixpkgs.nixlore.dev>
References: <122164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122164#pullrequestreview-655009167
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/122164

1 package marked as broken and skipped:
plover.stable

4 packages failed to build:
liquidctl python38Packages.ledgerwallet python39Packages.ledgerwallet python39Packages.liquidctl

29 packages built:
cm-rgb electron-cash electrum electrum-ltc hwi keepkey_agent ledger_agent onlykey-cli python38Packages.bitbox02 python38Packages.btchip python38Packages.ckcc-protocol python38Packages.hidapi python38Packages.keepkey python38Packages.ledgerblue python38Packages.python-u2flib-host trezorctl trezor_agent python39Packages.bitbox02 python39Packages.btchip python39Packages.ckcc-protocol python39Packages.hidapi python39Packages.hwi python39Packages.keepkey python39Packages.keepkey_agent python39Packages.ledger_agent python39Packages.ledgerblue python39Packages.python-u2flib-host python39Packages.trezor python39Packages.trezor_agent
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
