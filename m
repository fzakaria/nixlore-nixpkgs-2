From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libbsd,libmd}: update
Date: Sat, 05 Aug 2023 22:09:03 +0000
Message-ID: <247082.c1666621770@nixpkgs.nixlore.dev>
In-Reply-To: <247082@nixpkgs.nixlore.dev>
References: <247082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247082#issuecomment-1666621770
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for trying this out! Looks like the DPDK and Python failures are pre-existing, so Ceph (AArch64), QEMU (AArch64), diffoscope (x86-64) and Hydra (x86-64) are the main big regressions here. I'll try to look into those soon, but since some of those are quite large builds, could I trouble you to Gist the `nix log`s of the build failures if you have them to hand in case it's something obvious?

This should probably go to `staging` when it's ready, but I'll keep it on `master` for now for easier regression testing.
