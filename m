From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] zfsUnstable: 2.1.0-rc5 -> 2.1.0
Date: Fri, 23 Jul 2021 13:28:17 +0000
Message-ID: <131238.c885639278@nixpkgs.nixlore.dev>
In-Reply-To: <131238@nixpkgs.nixlore.dev>
References: <131238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131238#issuecomment-885639278
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arcstat` and `arc_summary` give errors on my machine
```
KeyError: 'evict_l2_eligible_mfu'
```
but that is due to the fact that I'm running the 2.0.5 kernel module and these new L2ARC parameters were added in the 2.1.0.

See the [release notes of ZFS 2.1.0](https://github.com/openzfs/zfs/releases/tag/zfs-2.1.0) and the L2ARC PR https://github.com/openzfs/zfs/pull/10743
