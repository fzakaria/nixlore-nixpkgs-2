From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812bu: init at 5.6.1.20210512
Date: Sun, 23 May 2021 10:37:09 +0000
Message-ID: <124117.c846541011@nixpkgs.nixlore.dev>
In-Reply-To: <124117@nixpkgs.nixlore.dev>
References: <124117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124117#issuecomment-846541011
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124117` at 069fffb3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.rtl8812bu
- linuxPackages_4_4.rtl8812bu
- linuxPackages_4_9.rtl8812bu
- linuxPackages_hardkernel_4_14.rtl8812bu
- linuxPackages_hardkernel_latest.rtl8812bu
- linuxPackages_latest-libre.rtl8812bu
- linuxPackages_testing_bcachefs.rtl8812bu
- linuxPackages_xanmod.rtl8812bu

  1 package failed to build:

- linuxPackages_5_12.rtl8812bu <https://gist.github.com/ab9c5a9e04ca13513d54ec4ab7eac46b>

  9 packages built successfully:

- linuxPackages.rtl8812bu (linuxPackages_5_10.rtl8812bu)
- linuxPackages_4_14.rtl8812bu
- linuxPackages_4_19.rtl8812bu
- linuxPackages_5_11.rtl8812bu (linuxPackages_latest.rtl8812bu)
- linuxPackages_5_4.rtl8812bu
- linuxPackages_hardened.rtl8812bu
- linuxPackages_latest_hardened.rtl8812bu
- linuxPackages_lqx.rtl8812bu
- linuxPackages_zen.rtl8812bu

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
