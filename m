From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-broker seem to be broken on current unstable
Date: Tue, 14 Dec 2021 10:12:49 +0000
Message-ID: <150658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150658
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't update to the current unstable with the following errors:
```
error: builder for '/nix/store/l5c61vf4ad6wm7igzf4rna85hra5dcda-dbus-broker-29.drv' failed with exit code 1;
       last 10 log lines:
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            1
       > Timeout:            0
       >
       > Full log written to /tmp/nix-build-dbus-broker-29.drv-0/source/build/meson-logs/testlog.txt
       > FAILED: meson-test
       > /nix/store/b1p9wa97fakdwmg7yyp1mancwg1icc2f-meson-0.57.1/bin/meson test --no-rebuild --print-errorlogs
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/l5c61vf4ad6wm7igzf4rna85hra5dcda-dbus-broker-29.drv'.
error: 1 dependencies of derivation '/nix/store/2vjx0cmjbwps4r4wbp6pvagr9i38scad-dbus-broker-29_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0h9vy9wq9hzb22sjvfbyph8ryl4hlcx-icons.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z1z503f03x41szar72hxvkqiqhi7lpdw-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yk27krc6hzvssdgngzvsnmgap2h5w0r9-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pnijif9vdv97qznr3hv8071a5v67rm9s-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zx7aix046q60agd9vsj6wm4zadl0a8aq-xsession-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k4875lzx8i9wjikchaaawk1az8w5r0yp-nixos-system-nixos-22.05.20211212.b0bf5f8.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to the latest unstable with dbus-broker installed

### Expected behavior
dbus-broker builds just fine

### Notify maintainers
@peterhoeg

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.3-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211126_55275fc`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [dbus-broker]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150658
