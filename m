From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: openGL does not work with Nvidia GPUs
Date: Wed, 16 Mar 2022 14:14:33 +0000
Message-ID: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This bug has been discussed over at the discourse: https://discourse.nixos.org/t/opengl-with-libvirt-and-nvidia-driver/7177

### Steps To Reproduce
Steps to reproduce the behavior:
Try to create a VM with either virt-manager or virsh, with SPICE openGL enabled

### Expected behavior
The expected behavior is that the VM would be created accordingly without throwing errors.
Note: This does work correctly on my Intel iGPU laptop.

### Error output
```
error: internal error: qemu unexpectedly closed the monitor: 2022-03-16T14:11:19.539281Z qemu-system-x86_64: egl: eglGetDisplay failed
2022-03-16T14:11:19.539339Z qemu-system-x86_64: Failed to initialize EGL render node for SPICE GL
```

### Notify maintainers
@fpletz @globin

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220311_d532269`
 - channels(root): `""`
 - channels(kranzes): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164436
