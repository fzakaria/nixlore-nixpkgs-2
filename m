From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Mon, 14 Aug 2023 23:28:37 +0000
Message-ID: <207970.r1577792972@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970#pullrequestreview-1577792972
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We are deprecating *all* `boot.loader.raspberrypi` options.

They were de-facto the moment they stopped working like one would expect.

It's, like, my opinion, but I personally think that adding that only to be removed in may/june next year isn't a good idea.

All the options work on the same semantics, and are are YMMV under the same conditions. If `config.txt` wouldn't be updated, it also wouldn't update U-Boot.
