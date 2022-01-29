From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Sat, 29 Jan 2022 03:10:26 +0000
Message-ID: <156071.c1024819302@nixpkgs.nixlore.dev>
In-Reply-To: <156071@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#issuecomment-1024819302
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be working, at least the simple variant, I'll have to test the multi variant tomorrow considering how long this takes.
I do get an error on the boot stage, but I'm not sure what it's about, and seems to be unrelated to bcachefs.
```
boot-after-install: connected to guest root shell
boot-after-install: (connecting took 0.06 seconds)
(finished: waiting for the VM to finish booting, in 0.11 seconds)
Test "Assert that /boot get mounted" failed with error: "[Errno 32] Broken pipe"
cleanup
(finished: cleanup, in 0.00 seconds)
boot-after-install # GRUB loading
kill vlan (pid 7)
builder for '/nix/store/f8hclfnnmb3c8s2xah0zp37cn68wd4lx-vm-test-run-installer-bcachefs-simple.drv' failed with exit code 1
error: build of '/nix/store/f8hclfnnmb3c8s2xah0zp37cn68wd4lx-vm-test-run-installer-bcachefs-simple.drv' failed
```
