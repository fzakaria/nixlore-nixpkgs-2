From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/nix.gc: Add optional randomized delay
Date: Sun, 20 Sep 2020 04:50:46 +0000
Message-ID: <98192.c695731753@nixpkgs.nixlore.dev>
In-Reply-To: <98192@nixpkgs.nixlore.dev>
References: <98192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98192#issuecomment-695731753
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It exposes the functionality in a slightly more friendly/documented way, and would provide some stability in case the systemd unit changed names or something like that (although I don't see a reason why it would). I don't have a really a great way to tell how many people would use this. If it turned out to be only me, then yeah, I agree it wouldn't make sense.
