From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: pythonPackages.zigpy-znp: init at 0.2.2; pythonPackages.zigpy: 0.22.2 -> 0.26.0; pythonPackages.zigpy-cc: 0.5.1 -> 0.5.2; pythonPackages.zigpy-xbee: 0.12.1 -> 0.13.0; pythonPackages.zigpy-zigate: 0.6.1 -> 0.6.2
Date: Sun, 25 Oct 2020 00:13:50 +0000
Message-ID: <101557.r516314928@nixpkgs.nixlore.dev>
In-Reply-To: <101557@nixpkgs.nixlore.dev>
References: <101557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101557#pullrequestreview-516314928
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I noticed a few components were loosing support during the last upgrade and didn't investigate. I'm sorry that broke your setup, I'll be more careful from now on.

You seem to introduce one spurious change in `zigpy-cc`. Apart from that things LGTM.

Result of `nixpkgs-review pr 101557` [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- python37Packages.bellows
- python37Packages.zha-quirks
- python37Packages.zigpy
- python37Packages.zigpy-cc
- python37Packages.zigpy-deconz
- python37Packages.zigpy-xbee
- python37Packages.zigpy-zigate
- python37Packages.zigpy-znp
- python38Packages.bellows
- python38Packages.zha-quirks
- python38Packages.zigpy
- python38Packages.zigpy-cc
- python38Packages.zigpy-deconz
- python38Packages.zigpy-xbee
- python38Packages.zigpy-zigate
- python38Packages.zigpy-znp
