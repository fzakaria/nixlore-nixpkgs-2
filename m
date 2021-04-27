From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.legacy_390: 390.138 -> 390.143
Date: Tue, 27 Apr 2021 17:44:19 +0000
Message-ID: <120857.c827792055@nixpkgs.nixlore.dev>
In-Reply-To: <120857@nixpkgs.nixlore.dev>
References: <120857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120857#issuecomment-827792055
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120857` run on i686-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages-libre.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11

  3 packages failed to build:

- linuxPackages_lqx.nvidia_x11
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_zen.nvidia_x11

  12 packages built:

- bumblebee
- linuxPackages.nvidia_x11
- linuxPackages_4_14.nvidia_x11
- linuxPackages_4_19.nvidia_x11
- linuxPackages_4_4.nvidia_x11
- linuxPackages_4_9.nvidia_x11
- linuxPackages_5_11.nvidia_x11
- linuxPackages_5_4.nvidia_x11
- linuxPackages_hardened.nvidia_x11
- linuxPackages_latest_hardened.nvidia_x11
- primus
- psensor

3 dependency-induced failures, but on mainstream kernels it went fine.
