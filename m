From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEmu: virtiofsd prone to be garbage collected.
Date: Mon, 15 Feb 2021 03:35:03 +0000
Message-ID: <113172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113172
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
libvirt can't find `virtfiofsd`
I'm unsure how to reference virtiofsd via libvirt xml without it being garbage collected.
I'm currently hard coding nix store:
```
$ find /nix -name 'virtiofsd'
/nix/store/c3nr4r9ld8np3yz31circxfqipinfchq-qemu-5.2.0/libexec/virtiofsd
/nix/store/2h7s274cwhw708giflvr1p3329ypm3vr-qemu-5.2.0/libexec/virtiofsd
```
**Expected behavior**
A consistent reference to virtiofsd either via a link in `/run/current-system` or putting it on the $PATH.

**Additional context**
https://libvirt.org/kbase/virtiofs.html#host-setup

**Notify maintainers**
@eelco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113172
