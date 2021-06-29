From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_5_13.perf: fix build
Date: Tue, 29 Jun 2021 03:35:36 +0000
Message-ID: <128537.c870204539@nixpkgs.nixlore.dev>
In-Reply-To: <128537@nixpkgs.nixlore.dev>
References: <128537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128537#issuecomment-870204539
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128537` at b0b15156 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxPackages_4_14.perf <https://gist.github.com/64f6850c5049436e9be4389fc4ce59f8>
- linuxPackages_4_19.perf <https://gist.github.com/1710ffffa788380ec08186006496f0f5>
- linuxPackages_4_4.perf <https://gist.github.com/19bac1cb490489d007b9a491ef3e94dd>
- linuxPackages_4_9.perf <https://gist.github.com/8cd19799322b3207a4736f5694364697>
- linuxPackages_hardkernel_4_14.perf <https://gist.github.com/1ad0ad6a7e0c5e140ffdb1eea251b8a1> (linuxPackages_hardkernel_latest.perf)
- linuxPackages_xanmod.perf <https://gist.github.com/9ac8eab3220c30c222c7d1e908d05b27>

  10 packages built successfully:

- cargo-flamegraph
- linuxPackages-libre.perf
- linuxPackages.perf (linuxPackages_5_10.perf ,linuxPackages_hardened.perf)
- linuxPackages_5_12.perf (linuxPackages_latest.perf ,linuxPackages_latest_hardened.perf)
- linuxPackages_5_13.perf
- linuxPackages_5_4.perf
- linuxPackages_latest-libre.perf
- linuxPackages_lqx.perf
- linuxPackages_testing_bcachefs.perf
- linuxPackages_zen.perf

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128537` at b0b15156 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxPackages_4_14.perf <https://gist.github.com/a4fba9f973670740c3ce1859032f04f3>
- linuxPackages_4_19.perf <https://gist.github.com/f22c692fbc659df4346cf4319d4f347c>
- linuxPackages_4_4.perf <https://gist.github.com/5d014447bab83729b69a7ee8bd1476b5>
- linuxPackages_4_9.perf <https://gist.github.com/17fed8a9e80392811a410d7c4ce92d54>
- linuxPackages_hardkernel_4_14.perf <https://gist.github.com/730009f70e56d863968b9e9b3d8f24d1> (linuxPackages_hardkernel_latest.perf)
- linuxPackages_xanmod.perf <https://gist.github.com/b7ec6769cf1ade41e46758acf35a5877>

  10 packages built successfully:

- cargo-flamegraph
- linuxPackages-libre.perf
- linuxPackages.perf (linuxPackages_5_10.perf ,linuxPackages_hardened.perf)
- linuxPackages_5_12.perf (linuxPackages_latest.perf ,linuxPackages_latest_hardened.perf)
- linuxPackages_5_13.perf
- linuxPackages_5_4.perf
- linuxPackages_latest-libre.perf
- linuxPackages_lqx.perf
- linuxPackages_testing_bcachefs.perf
- linuxPackages_zen.perf

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
