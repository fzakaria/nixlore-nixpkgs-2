From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installation-cd: Build Graphical ISOs for aarch64
Date: Sun, 28 Aug 2022 19:07:22 +0000
Message-ID: <188619.r1087901322@nixpkgs.nixlore.dev>
In-Reply-To: <188619@nixpkgs.nixlore.dev>
References: <188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188619#pullrequestreview-1087901322
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have not tested the resulting builds, but in principle it should *just work*, as there's nothing special with AArch64 systems when they boot with standards-based protocols (UEFI).

Obviously in the real world it will be "YMMV", but just as much as any other distro that *only* supports mainline. The limitations here will be whatever works with the current LTS of Linux. (Which is also true for x86_64!)

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
