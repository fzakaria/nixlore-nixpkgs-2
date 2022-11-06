From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: {5.19.16-lqx4,6.0.3-zen2} -> 6.0.6-{lqx1,zen1}
Date: Sun, 06 Nov 2022 21:46:23 +0000
Message-ID: <198949.c1304901774@nixpkgs.nixlore.dev>
In-Reply-To: <198949@nixpkgs.nixlore.dev>
References: <198949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198949#issuecomment-1304901774
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sad this got merged as I can no longer upgrade my install as ZFS is marked on broken on 6.x kernels.

We need versioning for zen and lqx kernels (although this time `boot.zfs.enableUnstable = true` seems to suffice).
