From: "kellian-cottart" <kellian-cottart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sat, 16 Apr 2022 18:49:33 +0000
Message-ID: <166858.c1100731817@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1100731817
X-GitHub-Login: kellian-cottart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astralbijection I'm using BTRFS, as you mentionned. I pulled your branch 5 hours ago.

I don't actually have any data on my pool, so it is not even a problem. I'll try switching to ZFS, see if it resolves the problem.

Thank you for the quick answer !

EDIT: I can't seem to be able to use ZFS though. `Error loading "zfs" module: failed to run: modprobe -b zfs:`. I'll look into it, even though I have zfsSupport enabled, as well as the zfs unstable package allowed.

EDIT2: It doesn't even seem that I can use ZFS at all on `lxd init`.
