From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: gldriverquery segfaults
Date: Tue, 30 May 2023 18:56:42 +0000
Message-ID: <234839.c1568923431@nixpkgs.nixlore.dev>
In-Reply-To: <234839@nixpkgs.nixlore.dev>
References: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839#issuecomment-1568923431
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this too.

Not sure why, but forcing another `sudo nixos-rebuild` and reboot seemed to have fixed my issue. 

Probably unrelated, but I had an unhealthy font cache, which were causing some other issues with cairo (which also resulted in a seg fault). Fixing the font issue (using a more commonly available font), then rebooting as I mentioned above got me back to healthy.
