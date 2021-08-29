From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sun, 29 Aug 2021 21:29:15 +0000
Message-ID: <135877.c907877076@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907877076
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
  /private/tmp/nix-build-qemu-host-cpu-only-6.1.0.drv-0/qemu-6.1.0/scripts/entitlement.sh qemu-system-x86_64 qemu-system-x86_64-unsigned ../pc-bios/qemu.rsrc ../accel/hvf/entitlements.plist
  /private/tmp/nix-build-qemu-host-cpu-only-6.1.0.drv-0/qemu-6.1.0/scripts/entitlement.sh: line 25: codesign: command not found
```
