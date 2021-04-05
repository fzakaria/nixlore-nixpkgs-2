From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 5.4 -> 5.10
Date: Mon, 05 Apr 2021 14:33:01 +0000
Message-ID: <117961.c813425096@nixpkgs.nixlore.dev>
In-Reply-To: <117961@nixpkgs.nixlore.dev>
References: <117961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-813425096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: Upgrade from linux-lts-5.10.25 to linux-lts 5.10.26 breaks bonding.

https://www.spinics.net/lists/netdev/msg731209.html
https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=linux-rolling-lts&id=9392b8219b62b0536df25c9de82b33f8a00881ef

Not our issue! :partying_face: 

Faulty commit was reverted in https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=linux-rolling-lts&id=36478a9ec5afd4efd031527d0371bf8f61e5aa91, just in time for 5.10.27.
