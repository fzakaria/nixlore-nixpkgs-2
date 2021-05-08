From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Sat, 08 May 2021 01:43:54 +0000
Message-ID: <122023.c834946912@nixpkgs.nixlore.dev>
In-Reply-To: <122023@nixpkgs.nixlore.dev>
References: <122023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122023#issuecomment-834946912
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine that this LC_ALL=C.UTF-8 issue is the same as https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-551419489.

We could probably set `LC_ALL=C.UTF-8` in `regenerate-hackage-packages.sh` for users that don't have this already set on their system.
