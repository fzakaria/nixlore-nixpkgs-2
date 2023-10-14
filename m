From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sat, 14 Oct 2023 12:22:31 +0000
Message-ID: <241534.c1762857907@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1762857907
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to migrate from `boot.loader.raspberryPi` to `boot.loader.generic-extlinux-compatible` (via the Raspberry Pi 4 module in `nixos-hardware`). I think I've got the dtparams -> device tree overlay solved, but it looks like the system keeps booting into the last generation that uses `boot.loader.raspberryPi`; what is the migration path here? I do see new entries in `/boot/extlinux/extlinux.conf`, and also the old ones from a couple of days ago before I made the aforementioned changes. This is all a bit of a pain.
