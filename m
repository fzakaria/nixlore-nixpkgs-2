From: "macalimlim" <macalimlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error on changing kernel from vanilla to zen
Date: Tue, 08 Feb 2022 12:08:29 +0000
Message-ID: <158604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158604
X-GitHub-Login: macalimlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to change my kernel package from vanilla to zen

### Steps To Reproduce
Steps to reproduce the behavior:
1. In configuration.nix
```nix
  boot.kernelPackages = pkgs.linuxKernel.kernels.linux_zen;
```
2. with root
```console
# nixos-rebuild boot
```

### Expected behavior
It should rebuild without worries. Next time I boot up, I should be using the zen kernel already (by running neofetch)

### Screenshots

![zen-kernel-rebuild-error](https://user-images.githubusercontent.com/5382992/152983265-469a8a32-31fa-439e-bbf7-024149d88b6e.png)

### Additional context
I also tried it with lqx and xanmod kernels, same error happened.

### Notify maintainers
@Atemu 
@andresilva 

### Metadata
```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335820.521e4d7d13b, nixos-hardware, nixos-unstable-22.05pre351891.fbd030fb2d8"`
 - nixpkgs: `/etc/.nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158604
