From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build of extra-utils (in stage-1) fails
Date: Wed, 30 Nov 2022 18:14:38 +0000
Message-ID: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *X*

### Build log

Full log available at https://gist.github.com/mhwombat/d2ec165227b1d0a6adb20f29dbb3b6c3

```
patching /nix/store/g13rzqqimgclvzb1414l8877k4qa7c9d-extra-utils/lib/libext2fs.so.2...
patchelf: missing ELF header
error: builder for '/nix/store/8ryi6wva8sycx228dzdg938ir50ivmp6-extra-utils.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/xyfzs6b6hv4gpgc1glpw69pdrch6pgiy-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s8pg4z5a0s4hr7aq83vj15dipi69n7pl-initrd-linux-5.15.79.drv' failed to build
error: 1 dependencies of derivation '/nix/store/anv9387fbpy95pkpjkw7idsgrjvnd69h-nixos-system-wombat11k-23.05pre429868.a115bb9bd56.drv' failed to build
```

### Additional context

### Notify maintainers

@pennae
@klemensn 
@trofi 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.11 (Raccoon), 22.11pre423448.a2a777538d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203780
