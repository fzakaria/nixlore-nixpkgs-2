From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Something doesn't working normally when building a system image
Date: Wed, 13 Oct 2021 03:28:36 +0000
Message-ID: <141446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I following the [NixOS wiki: Kernel Debugging with QEMU](https://nixos.wiki/wiki/Kernel_Debugging_with_QEMU) to setup my new kernel development workflow, when I following the Create a bootable NixOS image with no kernel section, I'm already prepared image.nix and config.nix, at build, build daemon stucked at Probing EDD (edd=off to disable)... OK

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write image.nix and config.nix
2. nix-build

### Expected behavior
The image will be built successfully and symlink result in work directory

### Notify maintainers
@erikarvstedt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- nixos/modules/profiles/qemu-guest.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141446
