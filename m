From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klibc: 2.0.8 -> 2.0.9
Date: Sat, 01 May 2021 18:49:39 +0000
Message-ID: <121417.c830677457@nixpkgs.nixlore.dev>
In-Reply-To: <121417@nixpkgs.nixlore.dev>
References: <121417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121417#issuecomment-830677457
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121417` at 6e164521 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.v86d
- linuxPackages_hardkernel_4_14.v86d
- linuxPackages_hardkernel_latest.v86d
- linuxPackages_latest-libre.v86d

  15 packages built successfully:

- klibc
- klibcShrunk
- linuxPackages.v86d (linuxPackages_5_10.v86d)
- linuxPackages_4_14.v86d
- linuxPackages_4_19.v86d
- linuxPackages_4_4.v86d
- linuxPackages_4_9.v86d
- linuxPackages_5_11.v86d (linuxPackages_latest.v86d)
- linuxPackages_5_4.v86d
- linuxPackages_hardened.v86d
- linuxPackages_latest_hardened.v86d
- linuxPackages_lqx.v86d
- linuxPackages_testing_bcachefs.v86d
- linuxPackages_xanmod.v86d
- linuxPackages_zen.v86d

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/klibc/default.nix:19:15:
```
   |
19 |   patches = [ ./no-reinstall-kernel-headers.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 121417` at 6e164521 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- klibc
- klibcShrunk

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/klibc/default.nix:19:15:
```
   |
19 |   patches = [ ./no-reinstall-kernel-headers.patch ];
   |               ^
```
