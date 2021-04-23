From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.0-rc3 -> 2.1.0-rc4
Date: Fri, 23 Apr 2021 11:01:32 +0000
Message-ID: <120317.c825580025@nixpkgs.nixlore.dev>
In-Reply-To: <120317@nixpkgs.nixlore.dev>
References: <120317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120317#issuecomment-825580025
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120317` at 33fff370 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.zfsUnstable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_latest-libre.zfsUnstable
- linuxPackages_testing_bcachefs.zfsUnstable
- linuxPackages_xanmod.zfsUnstable

  2 packages failed to build:

- linuxPackages_4_4.zfsUnstable <https://gist.github.com/66d4d7551ee706ad5bcc930e2601fa4a>
- linuxPackages_4_9.zfsUnstable <https://gist.github.com/85b1be5dc19ce31f986edef810f2965f>

  10 packages built successfully:

- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable ,linuxPackages_xen_dom0.zfsUnstable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfsUnstable
- linuxPackages_5_11.zfsUnstable (linuxPackages_latest.zfsUnstable ,linuxPackages_latest_xen_dom0.zfsUnstable)
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfsUnstable (linuxPackages_xen_dom0_hardened.zfsUnstable)
- linuxPackages_latest_hardened.zfsUnstable (linuxPackages_latest_xen_dom0_hardened.zfsUnstable)
- linuxPackages_lqx.zfsUnstable
- linuxPackages_zen.zfsUnstable
- zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120317` at 33fff370 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.zfsUnstable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_latest-libre.zfsUnstable

  3 packages skipped due to time constraints:

- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable)
- linuxPackages_5_11.zfsUnstable (linuxPackages_latest.zfsUnstable)
- zfsUnstable

  15 packages built successfully:

- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfsUnstable
- linuxPackages_4_4.zfsUnstable
- linuxPackages_4_9.zfsUnstable
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfsUnstable
- linuxPackages_latest_hardened.zfsUnstable
- linuxPackages_latest_xen_dom0.zfsUnstable
- linuxPackages_latest_xen_dom0_hardened.zfsUnstable
- linuxPackages_lqx.zfsUnstable
- linuxPackages_testing_bcachefs.zfsUnstable
- linuxPackages_xanmod.zfsUnstable
- linuxPackages_xen_dom0.zfsUnstable
- linuxPackages_xen_dom0_hardened.zfsUnstable
- linuxPackages_zen.zfsUnstable
