From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbostat: requires libcap to build
Date: Wed, 08 Jul 2020 06:25:31 +0000
Message-ID: <92678.r444444652@nixpkgs.nixlore.dev>
In-Reply-To: <92678@nixpkgs.nixlore.dev>
References: <92678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92678#pullrequestreview-444444652
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks!

Result of `nixpkgs-review pr 92678` [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:
- linuxPackages-libre.turbostat

- linuxPackages.turbostat (linuxPackages_5_4.turbostat ,linuxPackages_hardened.turbostat ,linuxPackages_xen_dom0.turbostat ,linuxPackages_xen_dom0_hardened.turbostat)

- linuxPackages_4_14.turbostat

- linuxPackages_4_19.turbostat

- linuxPackages_4_4.turbostat

- linuxPackages_4_9.turbostat

- linuxPackages_5_6.turbostat

- linuxPackages_5_7.turbostat (linuxPackages_latest.turbostat ,linuxPackages_latest_hardened.turbostat ,linuxPackages_latest_xen_dom0.turbostat ,linuxPackages_latest_xen_dom0_hardened.turbostat)

- linuxPackages_hardkernel_4_14.turbostat (linuxPackages_hardkernel_latest.turbostat)

- linuxPackages_latest-libre.turbostat

- linuxPackages_testing_bcachefs.turbostat

- Didn't build before this change, due to missing `<sys/capability.h>`
- Builds after this change.
- The `turbostat` utility runs.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
