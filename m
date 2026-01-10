From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 10 Jan 2026 03:03:12 +0000
Message-ID: <160923.c3731715855@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3731715855
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should work, but risks the same problem recurring in other services.

This doesn't strike me as a situation where NixOS is in any way forced to deviate from established convention, and I would rather we not do so gratuitously. If you think DEs (e.g. Plasma) are wrong to pass through PATH, and/or xdg-desktop-portal shouldn't rely on them doing so, then that issue should be raised upstream, not second-guessed in NixOS configuration defaults to the detriment of users.
