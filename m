From: "macalimlim" <macalimlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error when trying to install displaylink on zen kernel
Date: Wed, 09 Feb 2022 16:02:07 +0000
Message-ID: <158794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158794
X-GitHub-Login: macalimlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
An error is happening when I'm trying to install displaylink on a zen kernel

### Steps To Reproduce
Steps to reproduce the behavior:
1. Inside configuration.nix
```
services.xserver.videoDrivers = [ "displaylink" "modsetting" ];
```
2. nix-prefetch the displaylink driver from their website
3. Rebuild it
```
# nixos-rebuild switch
```

### Expected behavior
Getting displaylink driver to be installed and to be used for an Asus portable monitor

### Screenshots

![displaylink-zen-error](https://user-images.githubusercontent.com/5382992/153238420-7ddb9a7e-f3e2-4eef-be03-2b24e305a7d9.png)

### Additional context
It works fine with the vanilla kernel

### Notify maintainers
@nshalman 
@abbradar 
@peterhoeg 
@eyJhb 

### Metadata
```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.3-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335820.521e4d7d13b, nixos-hardware, nixos-unstable-22.05pre351891.fbd030fb2d8"`
 - nixpkgs: `/etc/.nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158794
