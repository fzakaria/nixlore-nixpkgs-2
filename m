From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: attribute 'kernelAtLeast' missing
Date: Sat, 21 May 2022 02:30:00 +0000
Message-ID: <173832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173832
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i try to rebuild my mobile nixos on the pinephone from latest unstable channel i get this error.
```
...
error: attribute 'kernelAtLeast' missing

       at /nix/store/9qk04qfc1vxa59h5ncdgyfch16bbbbyp-nixos/nixos/pkgs/top-level/linux-kernels.nix:249:42:

          248|   packagesFor = kernel_: lib.makeExtensible (self: with self;
          249|     let callPackage = newScope self; in {
             |                                          ^
          250|     inherit callPackage;
(use '--show-trace' to show detailed location information)
```
This issues is not present at 17c252aab1772d36acd6d3f57f6512f25b6f9e9c.

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot Pinephone from image https://davidak.de/tmp/gs6kzw3vhpdwkrmzk6wxd68fhap6hsdr-pine64-pinephone_full-disk-image.img
2. create config
3. nixos-rebuild

### Expected behavior

no errors

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
 - system: `"aarch64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.git.9e47e609715`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173832
