From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: exodus
Date: Sun, 08 Oct 2023 09:15:21 +0000
Message-ID: <259735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259735
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
add `exodus` to the package list and try to download it

### Build log
```
error: builder for '/nix/store/bp3h0i585x7ljx88qyr94r0apzhamgp3-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://downloads.exodus.com/releases/exodus-linux-x64-23.5.22.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0  6053    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/bp3h0i585x7ljx88qyr94r0apzhamgp3-source.drv'.
error: 1 dependencies of derivation '/nix/store/803xzpmsa78dvxfn49z7ach2pbkp85ri-exodus-23.5.22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6sdvp4yfgq68y9hglcky973k8kacrrch-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y3dmy20fxqr2fjh0mip128sd66n1js9z-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zf7bp6iw00fga9z7g8c6pf6i88cbv5l4-nixos-system-desktop-23.11.20230919.5ba549e.drv' failed to build

```
### Additional context

curl -I https://downloads.exodus.com/releases/exodus-linux-x64-23.5.22.zip fails with 403

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.11 (Tapir), 23.11.20230919.5ba549e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(iopq): `""`
 - channels(root): `"nixos, stable-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259735
