From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] openafs_1_9, linuxPackages.openafs_1_9: 1.9.0 -> 1.9.1
Date: Tue, 08 Jun 2021 15:13:11 +0000
Message-ID: <126216.c856858434@nixpkgs.nixlore.dev>
In-Reply-To: <126216@nixpkgs.nixlore.dev>
References: <126216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126216#issuecomment-856858434
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126216` at ba61fdde run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.openafs_1_9
- linuxPackages_hardkernel_latest.openafs_1_9
- linuxPackages_testing_bcachefs.openafs_1_9

  3 packages failed to build:

- linuxPackages_hardened.openafs_1_9 <https://gist.github.com/469a8be983b0d67703116018efba4e65>
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/f614ba3c2570aa67f632da5d8d14a9ef>
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/f8950a70b420043b93fe46f672994ccf>

  9 packages skipped due to time constraints:

- linuxPackages-libre.openafs_1_9
- linuxPackages.openafs_1_9 (linuxPackages_5_10.openafs_1_9)
- linuxPackages_4_14.openafs_1_9
- linuxPackages_4_4.openafs_1_9
- linuxPackages_4_9.openafs_1_9
- linuxPackages_5_11.openafs_1_9
- linuxPackages_5_12.openafs_1_9 (linuxPackages_latest.openafs_1_9)
- linuxPackages_latest-libre.openafs_1_9
- linuxPackages_zen.openafs_1_9

  4 packages built successfully:

- linuxPackages_4_19.openafs_1_9
- linuxPackages_5_4.openafs_1_9
- linuxPackages_lqx.openafs_1_9
- openafs_1_9

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
