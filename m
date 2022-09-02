From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BIOS interface looks strange when using QXL in QEMU/KVM
Date: Fri, 02 Sep 2022 17:14:12 +0000
Message-ID: <180838.c1235735850@nixpkgs.nixlore.dev>
In-Reply-To: <180838@nixpkgs.nixlore.dev>
References: <180838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180838#issuecomment-1235735850
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"tianocore" is from the uefi bios in OVMF ...
is this different?

```diff
-virtualisation.libvirtd.qemu.ovmf.packages = [ pkgs.OVMFFull.fd ];
+virtualisation.libvirtd.qemu.ovmf.packages = [ pkgs.OVMF.fd ];
```
