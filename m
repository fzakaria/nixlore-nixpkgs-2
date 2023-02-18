From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Sat, 18 Feb 2023 01:33:28 +0000
Message-ID: <216866.c1435442735@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866#issuecomment-1435442735
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lilyinstarlight I'm sure it's small, but could you comment the difference in system closure size caused by this?

Yep, will do!

> If we care about the shutdown ramfs matching the initrd, we could unpack it at boot instead of shutdown, and just leave it in there all boot long. This of course consumes extra system memory though. Tradeoffs, tradeoffs :)

I also thought about that but idk how much I trust `/run/initramfs` to continue existing from bootup to shutdown on every person's system every time...
