From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: {5.19.16-lqx4,6.0.3-zen2} -> 6.0.6-{lqx1,zen1}
Date: Sun, 06 Nov 2022 22:11:59 +0000
Message-ID: <198949.c1304907551@nixpkgs.nixlore.dev>
In-Reply-To: <198949@nixpkgs.nixlore.dev>
References: <198949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198949#issuecomment-1304907551
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need versioning for zen and lqx kernels (although this time `boot.zfs.enableUnstable = true` seems to suffice).

IMO, we shouldn't really maintain all versions of zen and lqx kernels. Right now they generally is already behind upstream for a few weeks in general, and adding more variants would just increase the burden of maintaining them.

However, maybe we could at least maintain the LTS versions side-by-side with the edge versions. This should cover the cases for ZFS users. That is, only if zen and lqx maintains LTS versions, otherwise we would just expose users to even more risk that it is already is of running those kernels.
