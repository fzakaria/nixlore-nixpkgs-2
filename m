From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xplr v0.21.3 on aarch64
Date: Tue, 22 Aug 2023 09:40:53 +0000
Message-ID: <250729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250729
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *xplr v0.21.3*

### Build log
```sh
error: builder for '/nix/store/8hfg52zmvqjlhbs8cchnx1z16q2qz1wc-xplr-0.21.3.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling gethostname v0.4.3
       >    Compiling natord v1.0.9
       >    Compiling home v0.5.5
       >    Compiling xdg v2.5.2
       >    Compiling xplr v0.21.3 (/build/source)
       > error: linker `aarch64-linux-gnu-gcc` not found
       >   |
       >   = note: No such file or directory (os error 2)
       >
       > error: could not compile `xplr` (bin "xplr") due to previous error
```
### Additional context

Running inside QEMU (UTM) on Apple M1 Pro

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.11 (Tapir), 23.11.20230819.d680ded`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels($USER): `"home-manager, nixos, nixpkgs"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/home/$USER/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250729
