From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Tue, 13 Jun 2023 21:27:12 +0000
Message-ID: <130125.c1590048441@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-1590048441
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hold up, I just also noticed that you have both `systemd-boot.enable = true;` and `grub.enable = true;`. I don't think that's supposed happen.

Thanks, I do indeed have both those enabled in the example docs I linked.  However, I checked the ones I'm actually using to build the system and they have `#systemd-boot.enable = true` commented out.  Still same problem.  Need to update my examples.

From digging around on the internet, it seems this error occurs on other Linux's sometimes too, it's not just a NixOS thing.  Will keep digging and see what I can figure out.
