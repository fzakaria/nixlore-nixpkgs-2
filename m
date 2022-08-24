From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `obconf` missing GSettings
Date: Wed, 24 Aug 2022 22:45:39 +0000
Message-ID: <188232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188232
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to run `obconf` and interacting with the GUI in any meaningful matter results in this error:
```
(obconf:23699): GLib-GIO-ERROR **: 00:37:55.569: No GSettings schemas are installed on the system
fish: Job 1, 'obconf' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `environment.systemPackages = [ pkgs.obconf ]`
2. Start `obconf` from the terminal
3. Either press `Install theme` or `Create theme archive`.

### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@sfrijters

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.20220821.23534df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(me): `"nixos-21.05.4470.3b422991781, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(root): `"nixos-21.11.334587.e6377ff3554, nixos-unstable-22.05pre338911.03ec468b140"`
 - nixpkgs: `/nix/store/mrf1rcmvfwsgdcrcvgg06mfz12im6inf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188232
