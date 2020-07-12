From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlite: init at 2020-03-31
Date: Sun, 12 Jul 2020 19:40:40 +0000
Message-ID: <92241.c657266303@nixpkgs.nixlore.dev>
In-Reply-To: <92241@nixpkgs.nixlore.dev>
References: <92241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92241#issuecomment-657266303
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting project. Just tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 92241"`

Results:
```

error: build of '/nix/store/jgahhaw0hmrymsvdyik1fm401zk81mgy-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/92241
2 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.rlite linuxPackages_hardkernel_latest.rlite

6 packages failed to build:
linuxPackages_5_6.rlite linuxPackages_5_7.rlite linuxPackages_latest-libre.rlite linuxPackages_latest_hardened.rlite linuxPackages_latest_xen_dom0.rlite linuxPackages_latest_xen_dom0_hardened.rlite

10 packages built:
linuxPackages-libre.rlite linuxPackages.rlite linuxPackages_4_14.rlite linuxPackages_4_19.rlite linuxPackages_4_4.rlite linuxPackages_4_9.rlite linuxPackages_hardened.rlite linuxPackages_testing_bcachefs.rlite linuxPackages_xen_dom0.rlite linuxPackages_xen_dom0_hardened.rlite
```
