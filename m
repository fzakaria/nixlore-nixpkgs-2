From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8192eu: 4.4.1.20200620 -> unstable-2021-01-11
Date: Mon, 25 Jan 2021 16:47:24 +0000
Message-ID: <110786.r575592349@nixpkgs.nixlore.dev>
In-Reply-To: <110786@nixpkgs.nixlore.dev>
References: <110786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110786#pullrequestreview-575592349
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 110786` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxPackages-libre.rtl8192eu

  16 packages built:

- linuxPackages.rtl8192eu
- linuxPackages_4_14.rtl8192eu
- linuxPackages_4_19.rtl8192eu
- linuxPackages_4_4.rtl8192eu
- linuxPackages_4_9.rtl8192eu
- linuxPackages_5_10.rtl8192eu
- linuxPackages_hardened.rtl8192eu
- linuxPackages_latest-libre.rtl8192eu
- linuxPackages_latest_hardened.rtl8192eu
- linuxPackages_latest_xen_dom0.rtl8192eu
- linuxPackages_latest_xen_dom0_hardened.rtl8192eu
- linuxPackages_lqx.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_xen_dom0.rtl8192eu
- linuxPackages_xen_dom0_hardened.rtl8192eu
- linuxPackages_zen.rtl8192eu

Error for `linuxPackages-libre.rtl8192eu`:
```
builder for '/nix/store/hg7kjfjgffx9p5wcpc2yg19g31x6va1l-linux-config-5.4.92.drv' failed with exit code 1; last 10 log lines:
  applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
  patching file net/bridge/br_private.h
  Hunk #1 succeeded at 46 (offset 7 lines).
  applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
  patching file security/keys/request_key.c
  applying patch /nix/store/2lr5rrl7ipi8yf0vw8bacqxv1xaw7gph-rtl8761b-support.patch
  patching file drivers/bluetooth/btrtl.c
  Hunk #1 FAILED at 130.
  Hunk #2 succeeded at 255 (offset 4 lines).
  1 out of 2 hunks FAILED -- saving rejects to file drivers/bluetooth/btrtl.c.rej
cannot build derivation '/nix/store/rvnjsf94c4lccjjyivq9133xvp61l7vj-linux-5.4.92.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ssv533mzgzdlh1r28jdn8vhy3hnra5ih-rtl8192eu-5.4.92-unstable-2021-01-11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6jhfl1x1prwvdka6hp9jyx1ib72a04aq-env.drv': 1 dependencies couldn't be built
```
I don't think that is related to this PR, so LGTM :)

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
