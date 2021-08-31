From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: fix m4 script when not using GCC
Date: Tue, 31 Aug 2021 12:32:03 +0000
Message-ID: <136251.c909193787@nixpkgs.nixlore.dev>
In-Reply-To: <136251@nixpkgs.nixlore.dev>
References: <136251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136251#issuecomment-909193787
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136251` at 5280cdee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable

  1 package failed to build:

- linuxPackages_5_14.zfs <https://gist.github.com/ee1e48f2e5e504fbe2c291e3f08c69e4> (linuxPackages_5_14.zfsStable ,linuxPackages_5_14.zfsUnstable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)

  5 packages skipped due to time constraints:

- linuxPackages-libre.zfs (linuxPackages-libre.zfsStable ,linuxPackages-libre.zfsUnstable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable ,linuxPackages_4_4.zfsUnstable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable ,linuxPackages_4_9.zfsUnstable)
- linuxPackages_latest-libre.zfs (linuxPackages_latest-libre.zfsStable ,linuxPackages_latest-libre.zfsUnstable)
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  11 packages built successfully:

- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)
- linuxPackages_4_14_hardened.zfs (linuxPackages_4_14_hardened.zfsStable ,linuxPackages_4_14_hardened.zfsUnstable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)
- linuxPackages_4_19_hardened.zfs (linuxPackages_4_19_hardened.zfsStable ,linuxPackages_4_19_hardened.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_5_10_hardened.zfs ,linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxPackages_5_13.zfs (linuxPackages_5_13.zfsStable ,linuxPackages_5_13.zfsUnstable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)
- linuxPackages_5_4_hardened.zfs (linuxPackages_5_4_hardened.zfsStable ,linuxPackages_5_4_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136251` at 5280cdee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

  1 package failed to build:

- linuxPackages_5_14.zfs <https://gist.github.com/e19dd51745cb7781339295e7eb8de931> (linuxPackages_5_14.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable)

  21 packages skipped due to time constraints:

- linuxPackages-libre.zfs (linuxPackages-libre.zfsStable)
- linuxPackages-libre.zfsUnstable
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_14_hardened.zfs (linuxPackages_4_14_hardened.zfsStable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_4_19_hardened.zfs (linuxPackages_4_19_hardened.zfsStable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable)
- linuxPackages_hardened.zfs (linuxPackages_5_10_hardened.zfs ,linuxPackages_hardened.zfsStable)
- ...

  14 packages built successfully:

- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_14_hardened.zfsUnstable
- linuxPackages_4_19.zfsUnstable
- linuxPackages_4_19_hardened.zfsUnstable
- linuxPackages_4_4.zfsUnstable
- linuxPackages_4_9.zfsUnstable
- linuxPackages_hardened.zfsUnstable (linuxPackages_5_10_hardened.zfsUnstable)
- linuxPackages_5_13.zfsUnstable
- linuxPackages_5_14.zfsUnstable (linuxPackages_latest.zfsUnstable)
- linuxPackages_5_4.zfsUnstable
- linuxPackages_5_4_hardened.zfsUnstable
- linuxPackages_lqx.zfsUnstable
- linuxPackages_testing_bcachefs.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
