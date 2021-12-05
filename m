From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sun, 05 Dec 2021 21:08:37 +0000
Message-ID: <148637.c986300655@nixpkgs.nixlore.dev>
In-Reply-To: <148637@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#issuecomment-986300655
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Thanks for taking a look but, sorry, I decided to do a bit of a rewrite and ask for another review.  `gre` interfaces are more like `sit` interfaces, i.e. they're a point-to-point link which don't have an IP address, netmask, etc.  The previous configuration would allow the user to set an IP address on the GRE tunnel which doesn't make sense.  The new rewrite should fix this.  I'll also look at creating some tests.

Thanks!
