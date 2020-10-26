From: "dmanam" <dmanam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission daemon cannot connect to trackers on unstable channel
Date: Mon, 26 Oct 2020 16:15:29 +0000
Message-ID: <98904.c716656576@nixpkgs.nixlore.dev>
In-Reply-To: <98904@nixpkgs.nixlore.dev>
References: <98904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98904#issuecomment-716656576
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `systemd-resolved` symlinks `/etc/resolv.conf` to `/run/systemd/resolve/stub-resolv.conf`. Adding that to `BindReadOnlyPaths` fixed this issue for me.
