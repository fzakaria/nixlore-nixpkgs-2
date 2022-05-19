From: "MetalNeo" <MetalNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf-unwrapped is failing to build
Date: Thu, 19 May 2022 14:25:25 +0000
Message-ID: <173627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173627
X-GitHub-Login: MetalNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build/install `librewolf-wayland` or `librewolf-unwrapped`

### Build log
```
buildPhase completed in 51 minutes 15 seconds
glibPreInstallPhase
installing
Running "pip check" to verify compatibility between the system Python and the "mach" site.
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
 0:00.63(B /nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3/bin/make -C . -j12 -s -w buildsymbols(B(B
cp: missing destination file operand after '/nix/store/8x6m9ychrwwgdaj5rs5ynjppd179dl5y-librewolf-unwrapped-100.0-3-symbols/'
Try 'cp --help' for more information.
error: builder for '/nix/store/wq77wmqfkvhxq9md1494mzb2c0ifxm4f-librewolf-unwrapped-100.0-3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/0lglhihxl4in7xd8isgncwqivilm07zf-librewolf-100.0-3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ig31312df1278jrdf4wazxknwb6qy3d-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mi4jix29dkiq35g2bv3lf2mbyx26zh4-nixos-system-nixos-22.05pre378063.1d7db1b9e4c.drv' failed to build
```

### Additional context
N/A

### Notify maintainers
@squalus 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5-zen1, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(metalneo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173627
