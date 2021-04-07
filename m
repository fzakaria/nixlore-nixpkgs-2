From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Wed, 07 Apr 2021 17:36:12 +0000
Message-ID: <103816.c815096924@nixpkgs.nixlore.dev>
In-Reply-To: <103816@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#issuecomment-815096924
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @wedens, thanks for packaging vendor-reset.

i just ran nixpkgs-review again:

Result of `nixpkgs-review pr 103816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- linuxPackages-libre.vendor-reset
- linuxPackages_4_14.vendor-reset
- linuxPackages_4_4.vendor-reset
- linuxPackages_4_9.vendor-reset
- linuxPackages_hardkernel_4_14.vendor-reset
- linuxPackages_hardkernel_latest.vendor-reset
- linuxPackages_latest-libre.vendor-reset

  13 packages built:

- linuxPackages.vendor-reset (linuxPackages_5_10.vendor-reset)
- linuxPackages_4_19.vendor-reset
- linuxPackages_5_11.vendor-reset (linuxPackages_latest.vendor-reset)
- linuxPackages_5_4.vendor-reset
- linuxPackages_hardened.vendor-reset
- linuxPackages_latest_hardened.vendor-reset
- linuxPackages_latest_xen_dom0.vendor-reset
- linuxPackages_latest_xen_dom0_hardened.vendor-reset
- linuxPackages_lqx.vendor-reset
- linuxPackages_testing_bcachefs.vendor-reset
- linuxPackages_xen_dom0.vendor-reset
- linuxPackages_xen_dom0_hardened.vendor-reset
- linuxPackages_zen.vendor-reset

does this resolve the [change-request](https://github.com/NixOS/nixpkgs/pull/103816#pullrequestreview-570694360), @SuperSandro2000?
