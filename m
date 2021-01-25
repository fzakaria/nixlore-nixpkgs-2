From: "indocomsoft" <indocomsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu 5.2.0: rm: cannot remove '.../share/applications/qemu.desktop': No such file or directory
Date: Mon, 25 Jan 2021 13:47:40 +0000
Message-ID: <110772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110772
X-GitHub-Login: indocomsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

When building qemu, I get the error message:
```
rm: cannot remove '/nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/applications/qemu.desktop': No such file or directory
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install qemu

**Expected behavior**
qemu to succeed building

**Screenshots**
None

**Additional context**
Related log:
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/openbios-sparc32
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/u-boot.e500
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/s390-ccw.img
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/opensbi-riscv32-generic-fw_dynamic.elf
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/openbios-sparc64
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/opensbi-riscv64-generic-fw_dynamic.elf
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/s390-netboot.img
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/hppa-firmware.img
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/openbios-ppc
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/qemu/palcode-clipper
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-io
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-img
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-edid
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-storage-daemon
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-nbd
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-pr-helper
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/elf2dmp
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-arm
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin/qemu-ga
shrinking /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/libexec/qemu-bridge-helper
gzipping man pages under /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/man/
strip is /nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/libexec  /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/bin
patching script interpreter paths in /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0
checking for references to /build/ in /nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
find: '/nix/store/f64svvbdd466kwaay0j52jnbym0isq80-qemu-5.2.0-ga': No such file or directory
strip is /nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/strip
rm: cannot remove '/nix/store/hk4qfknwzfpql2fmpz9pcd9g65dz2biy-qemu-5.2.0/share/applications/qemu.desktop': No such file or directory
builder for '/nix/store/0km0c3mxjxf1ksh8gisigw7afv79aamn-qemu-5.2.0.drv' failed with exit code 1
```
**Notify maintainers**

@flokli

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.9, NixOS, 21.03.git.dece3e543e6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - nixpkgs: `/home/julius/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110772
