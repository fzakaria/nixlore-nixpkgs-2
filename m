From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfs: unstable-2021-06-25 -> unstable-2021-09-21
Date: Sat, 25 Sep 2021 19:07:03 +0000
Message-ID: <139461.c927169350@nixpkgs.nixlore.dev>
In-Reply-To: <139461@nixpkgs.nixlore.dev>
References: <139461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139461#issuecomment-927169350
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139461` at 5ca61036 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.apfs
- linuxPackages_hardkernel_latest.apfs

  5 packages failed to build:

- linuxPackages_4_14_hardened.apfs <https://gist.github.com/fcd7b5ac76bde816c445807795c08c2f> (linuxKernel.packages.linux_4_14_hardened.apfs)
- linuxPackages_4_19_hardened.apfs <https://gist.github.com/8993228264633c9bbe46e30b3eb4d78d> (linuxKernel.packages.linux_4_19_hardened.apfs)
- linuxKernel.packages.linux_4_4.apfs <https://gist.github.com/efc69d9ef1a7baeb0f6830a47456efaa>
- linuxPackages_5_14_hardened.apfs <https://gist.github.com/d104bd232a18039774892f72035f5b02> (linuxKernel.packages.linux_5_14_hardened.apfs)
- linuxPackages-libre.apfs <https://gist.github.com/d69a3f654fe624072f06fab0a9fb8435> (linuxKernel.packages.linux_libre.apfs)

  3 packages skipped due to time constraints:

- linuxPackages_hardened.apfs (linuxPackages_5_10_hardened.apfs)
- linuxPackages_5_4_hardened.apfs (linuxKernel.packages.linux_5_4_hardened.apfs)
- linuxPackages_latest-libre.apfs (linuxKernel.packages.linux_latest_libre.apfs)

  12 packages built successfully:

- linuxKernel.packages.linux_4_14.apfs
- linuxKernel.packages.linux_4_19.apfs
- linuxKernel.packages.linux_4_9.apfs
- linuxPackages.apfs (linuxKernel.packages.linux_5_10.apfs)
- linuxKernel.packages.linux_5_13.apfs
- linuxPackages_5_13_hardened.apfs (linuxKernel.packages.linux_5_13_hardened.apfs)
- linuxPackages_latest.apfs (linuxKernel.packages.linux_5_14.apfs)
- linuxKernel.packages.linux_5_4.apfs
- linuxPackages_lqx.apfs (linuxKernel.packages.linux_lqx.apfs)
- linuxPackages_testing_bcachefs.apfs (linuxKernel.packages.linux_testing_bcachefs.apfs)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139461` at 5ca61036 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.apfs
- linuxKernel.packages.linux_testing_bcachefs.apfs
- linuxPackages_hardkernel_latest.apfs
- linuxPackages_testing_bcachefs.apfs

  3 packages failed to build:

- linuxPackages_4_14_hardened.apfs <https://gist.github.com/6588e279ecf1fb4de7922a0bf05cf5bc> (linuxKernel.packages.linux_4_14_hardened.apfs)
- linuxPackages_hardened.apfs <https://gist.github.com/6b56a6e90236d79ee64d9f0a06b30af4> (linuxPackages_5_10_hardened.apfs)
- linuxPackages_5_4_hardened.apfs <https://gist.github.com/74b1c5c425e7c95be0eb653e117ee902> (linuxKernel.packages.linux_5_4_hardened.apfs)

  6 packages skipped due to time constraints:

- linuxPackages_4_19_hardened.apfs (linuxKernel.packages.linux_4_19_hardened.apfs)
- linuxKernel.packages.linux_4_4.apfs
- linuxKernel.packages.linux_4_9.apfs
- linuxPackages_5_14_hardened.apfs (linuxKernel.packages.linux_5_14_hardened.apfs)
- linuxPackages-libre.apfs (linuxKernel.packages.linux_libre.apfs)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)

  10 packages built successfully:

- linuxKernel.packages.linux_4_14.apfs
- linuxKernel.packages.linux_4_19.apfs
- linuxPackages.apfs (linuxKernel.packages.linux_5_10.apfs)
- linuxKernel.packages.linux_5_13.apfs
- linuxPackages_5_13_hardened.apfs (linuxKernel.packages.linux_5_13_hardened.apfs)
- linuxPackages_latest.apfs (linuxKernel.packages.linux_5_14.apfs)
- linuxKernel.packages.linux_5_4.apfs
- linuxPackages_latest-libre.apfs (linuxKernel.packages.linux_latest_libre.apfs)
- linuxPackages_lqx.apfs (linuxKernel.packages.linux_lqx.apfs)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
