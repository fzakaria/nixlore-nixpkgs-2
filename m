From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Sun, 21 Aug 2022 21:43:10 +0000
Message-ID: <168092.c1221626126@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1221626126
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-installed nixos and warp is now working.  It's spamming the logfile, though.

That leads me to believe that some other service did not clean up after itself after I removed them from the system config.  I will re-enable other services one-by-one and try to pin down what it was conflicting with.

Here is what it's spamming to the logfile.

https://hastebin.skyra.pw/ogojepamok.rust

Also, I noticed that `ip addr` shows the `CloudflareWARP` device now.  It was never there before.
