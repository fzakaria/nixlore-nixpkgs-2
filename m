From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsimonious: disable benchmark tests that may fail
Date: Mon, 13 Mar 2023 10:28:56 +0000
Message-ID: <211184.c1465882653@nixpkgs.nixlore.dev>
In-Reply-To: <211184@nixpkgs.nixlore.dev>
References: <211184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211184#issuecomment-1465882653
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211184` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- grab-site
- python311Packages.buildbot
- python311Packages.buildbot-full
- python311Packages.buildbot-ui

  36 packages built:

- baserow
- buildbot-worker (python310Packages.buildbot-worker)
- gnome-keysign
- http-prompt
- magic-wormhole (python310Packages.magic-wormhole)
- paperless-ngx
- python310Packages.autobahn
- python310Packages.cairo-lang
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.daphne
- python310Packages.eth-abi
- python310Packages.eth-account
- python310Packages.labgrid
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-transit-relay
- python310Packages.parsimonious
- python310Packages.py-eth-sig-utils
- python310Packages.web3
- python311Packages.autobahn
- python311Packages.buildbot-worker
- python311Packages.cairo-lang
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.daphne
- python311Packages.eth-abi
- python311Packages.eth-account
- python311Packages.labgrid
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-transit-relay
- python311Packages.parsimonious
- python311Packages.py-eth-sig-utils
- python311Packages.web3
- styx
- tahoe-lafs
