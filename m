From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: {5.19.16-lqx4,6.0.3-zen2} -> 6.0.6-{lqx1,zen1}
Date: Sun, 06 Nov 2022 23:12:45 +0000
Message-ID: <198949.c1304921438@nixpkgs.nixlore.dev>
In-Reply-To: <198949@nixpkgs.nixlore.dev>
References: <198949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198949#issuecomment-1304921438
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sad this got merged as I can no longer upgrade my install as ZFS is marked on broken on 6.x kernels.
> 
> We need versioning for zen and lqx kernels (although this time `boot.zfs.enableUnstable = true` seems to suffice).

I love ZFS, I thought about delaying the update as much as I could, and by luck damentz delayed it too. But once he bumped, I ended up moving to `enableUnstable` like you.
