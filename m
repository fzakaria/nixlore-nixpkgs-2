From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission daemon cannot connect to trackers on unstable channel
Date: Fri, 07 Jun 2024 17:43:29 +0000
Message-ID: <98904.c2155263587@nixpkgs.nixlore.dev>
In-Reply-To: <98904@nixpkgs.nixlore.dev>
References: <98904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98904#issuecomment-2155263587
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems that `systemd-resolved` symlinks `/etc/resolv.conf` to `/run/systemd/resolve/stub-resolv.conf`. Adding that to `BindReadOnlyPaths` fixed this issue for me.
> 
> Thank you! I have experienced this on 24.05 as I use systemd-resolved on my machine.

Make a PR please?
