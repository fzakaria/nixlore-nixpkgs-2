From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor,zenpower: switch to maintained forks
Date: Sat, 21 Aug 2021 16:49:14 +0000
Message-ID: <135085.c903143616@nixpkgs.nixlore.dev>
In-Reply-To: <135085@nixpkgs.nixlore.dev>
References: <135085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135085#issuecomment-903143616
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135085` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.zenpower
- linuxPackages_4_4.zenpower
- linuxPackages_4_9.zenpower
- linuxPackages_hardkernel_4_14.zenpower
- linuxPackages_hardkernel_latest.zenpower
- linuxPackages_latest-libre.zenpower

  4 packages failed to build:

- linuxPackages_4_14_hardened.zenpower
- linuxPackages_4_19_hardened.zenpower
- linuxPackages_hardened.zenpower (linuxPackages_5_10_hardened.zenpower)
- linuxPackages_5_4_hardened.zenpower

  10 packages built:

- linuxPackages.zenpower (linuxPackages_5_10.zenpower)
- linuxPackages_4_14.zenpower
- linuxPackages_4_19.zenpower
- linuxPackages_5_13.zenpower (linuxPackages_latest.zenpower)
- linuxPackages_5_4.zenpower
- linuxPackages_lqx.zenpower
- linuxPackages_testing_bcachefs.zenpower
- linuxPackages_xanmod.zenpower
- linuxPackages_zen.zenpower
- zenmonitor

hardened failures are preexisting
