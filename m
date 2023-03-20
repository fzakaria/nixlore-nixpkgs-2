From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Mon, 20 Mar 2023 19:03:44 +0000
Message-ID: <221547.c1476785069@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1476785069
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what it looks like at that mark on my local machine:
```
397/648 qemu:qtest+qtest-mips64 / qtest-mips64/qmp-cmd-test                                OK                14.25s   65 subtests passedassed

Unknown TAP version. The first line MUST be `TAP version <int>`. Assuming version 12.

qemu:qtest+qtest-hppa / qtest-hppa/readconfig-test time out (After 1500 seconds)                             1499/ 1500s
398/648 qemu:qtest+qtest-hppa / qtest-hppa/readconfig-test                                 TIMEOUT         1500.02s   killed by signal 15 SIGTERM
>>> G_TEST_DBUS_DAEMON=/private/tmp/nix-build-qemu-8.0.0-rc0.drv-0/qemu-8.0.0-rc0/tests/dbus-vmstate-daemon.sh QTEST_QEMU_BINARY=./qemu-system-hppa QTEST_QEMU_IMG=./qemu-img MALLOC_PERTURB_=59 /private/tmp/nix-build-qemu-8.0.0-rc0.drv-0/qemu-8.0.0-rc0/build/tests/qtest/readconfig-test --tap -k
 ✀  
stderr:
bind: Invalid argument
qemu-system-hppa: warning: Spice: ../server/reds.cpp:3390:do_spice_init: Failed to open SPICE sockets
qemu-system-hppa: failed to initialize spice server


Unknown TAP version. The first line MUST be `TAP version <int>`. Assuming version 12.


399/648 qemu:qtest+qtest-mips64 / qtest-mips64/netdev-socket                               OK                 5.03s   9 subtests passedassed
```
