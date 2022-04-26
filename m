From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kalendar: Icon theme "breeze" not found.
Date: Tue, 26 Apr 2022 01:34:19 +0000
Message-ID: <170352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170352
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

kalendar fails to launch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p kalendar` on unstable

### Expected behavior
The application starts

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
QML debugging is enabled. Only use this in a safe environment.
Icon theme "breeze" not found.
Icon theme "breeze" not found.
fish: Job 1, 'kalendar' terminated by signal SIGSEGV (Address boundary error)
```
Also do we really need QML debugging?

### Notify maintainers

@SuperSandro2000
@hqurve
@chuangzhu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(anthonyjrabbito): `"latest-22.05pre369988.1ffba9f2f68, nixos-21.11.337114.9887f024766"`
 - nixpkgs: `/nix/store/vixwi1vkcmhfj2lcc1x5mjf70jdsgrgk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170352
