From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidia_x11: 525.89.02 -> 530.41.03
Date: Fri, 24 Mar 2023 10:32:00 +0000
Message-ID: <222762.c1482583093@nixpkgs.nixlore.dev>
In-Reply-To: <222762@nixpkgs.nixlore.dev>
References: <222762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222762#issuecomment-1482583093
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are legacy3{4,9}0 supposed to be broken on every kernel release? I remember seeing us applying patches to fix their build on newer kernels.

As per https://forums.developer.nvidia.com/t/unix-graphics-feature-deprecation-schedule/60588 the `390` branch stopped receiving updates at the start of this year. 
The `340` branch hasn't been updated since 2019 and is pretty much completely incompatible with all graphics applications in nixpkgs because it does not support `libglvnd`.

EDIT: looks like arch applies the 470xx patch to the 390 driver for 6.2 support
