From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Sat, 20 Mar 2021 02:06:58 +0000
Message-ID: <112318.c803226531@nixpkgs.nixlore.dev>
In-Reply-To: <112318@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#issuecomment-803226531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112318` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.labgrid: log was empty
- python39Packages.labgrid: log was empty

20 packages built:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- gnome-keysign
- grab-site
- magic-wormhole (python38Packages.magic-wormhole)
- python38Packages.autobahn
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.python-binance
- python38Packages.txaio
- python39Packages.autobahn
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.python-binance
- python39Packages.txaio

---

python3.8-pytest-dependency fails to build with many test failures.
