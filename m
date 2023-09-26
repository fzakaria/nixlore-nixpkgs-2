From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] Jellyfin{,-web}: 10.8.10 -> 10.8.11
Date: Tue, 26 Sep 2023 06:02:41 +0000
Message-ID: <257370.c1734881390@nixpkgs.nixlore.dev>
In-Reply-To: <257370@nixpkgs.nixlore.dev>
References: <257370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257370#issuecomment-1734881390
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Unexpected error: command failed with exit code 1

Attempted: jellyfin, jellyfin-web, jellyfin.passthru.tests

The following builds were skipped because they don't evaluate on x86_64-linux: jellyfin-web.passthru.tests

error: 1 dependencies of derivation '/nix/store/pd0whv3g114qhyj40znnpbvfqdvcg8mj-unit-jellyfin.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gnwfqik5sh5vajlkmn9g4ybr4xs9p07r-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rmvn735f2riw2kdb1x5vzxzs3fcym3zk-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/snfznjp976hz068ppa9hifd0qzb4wmxh-nixos-system-machine-23.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3b42v50fw9161j0qibprdw7hk3by62x4-closure-info.drv' failed to build
error: 2 dependencies of derivation '/nix/store/54lfj4658cqcl2knsg06gj74m0ahdw9v-run-nixos-vm.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2flmr5vi2slmxzlk2w4i9s6dikmw00lr-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m2pbw8pwwc7awazlg5qhgy5iki6mn1cn-nixos-test-driver-jellyfin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l5nmx08b8y4rjs579f110xb5qxbzbqf5-vm-test-run-jellyfin.drv' failed to build
error: build of '/nix/store/2g04fm2ysd56w6ymv3llsrvh36da93kg-jellyfin-10.8.11.drv', '/nix/store/g70l8f08880r2q1k24392s31g0kb98pc-jellyfin-web-10.8.11.drv', '/nix/store/l5nmx08b8y4rjs579f110xb5qxbzbqf5-vm-test-run-jellyfin.drv' failed
```
