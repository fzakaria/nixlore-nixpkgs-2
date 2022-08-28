From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mautrix: 0.17.3 -> 0.17.8
Date: Sun, 28 Aug 2022 11:43:56 +0000
Message-ID: <186746.c1229439670@nixpkgs.nixlore.dev>
In-Reply-To: <186746@nixpkgs.nixlore.dev>
References: <186746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186746#issuecomment-1229439670
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186746` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mautrix-signal

  3 packages built:

- mautrix-facebook
- python310Packages.mautrix (python310Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

Looks like python3.10-mautrix-signal package is broken on master.
See https://hydra.nixos.org/build/188490266
