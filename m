From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: latest compatible kernel is 6.1 rather than 6.2
Date: Fri, 24 Mar 2023 20:36:20 +0000
Message-ID: <222942.c1483378025@nixpkgs.nixlore.dev>
In-Reply-To: <222942@nixpkgs.nixlore.dev>
References: <222942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222942#issuecomment-1483378025
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure I want to apply patches to ZFS to fix the issue, what the others think?
> 
> @RaitoBezarius I'm not an aarch64 user but I'd rather have ZFS on 6.2 than not. I try to stay on the latest stable according to kernel.org
> 
> If it is an arch-specific issue with latest stable kernel version, surely OpenZFS project would be willing to accept the change upstream?

Specifically, we need to have: https://github.com/openzfs/zfs/commit/3ace9dea01f2088e81c0b90ca8e07faad7364eca and https://github.com/openzfs/zfs/commit/2e9c9b792fd34b4fe1fb524444529f41bcb1b7c5 as patches to fix it.

I will open another proposal with those patches.
