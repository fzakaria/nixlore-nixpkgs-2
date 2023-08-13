From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Sun, 13 Aug 2023 11:26:50 +0000
Message-ID: <245561.c1676327655@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1676327655
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW we should probably stop recommending `latestCompatibleLinuxPackages` and encourage folks to actually pin their kernel, which is especially sensible when using out-of-tree modules like ZFS that don't receive any support from the kernel. That way, it's at least clear that there's problem before booting into a configuration with broken graphics.
