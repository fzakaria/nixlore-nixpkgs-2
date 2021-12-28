From: "grnnja" <grnnja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger-live-desktop does not start
Date: Tue, 28 Dec 2021 07:08:06 +0000
Message-ID: <152423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152423
X-GitHub-Login: grnnja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ledger-live-desktop hangs and does not open a window

### Steps To Reproduce
Steps to reproduce the behavior:
1. install ledger-live-desktop
2. launch in terminal

### Expected behavior
ledger-live-desktop opens a new window with the program in it.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
this gets printed in the terminal:
```Ledger Live 2.36.3
init
Checking for update
spawned internal process 97
Update for version 2.36.3 is not available (latest version: 2.36.3, downgrade is disallowed).
```
and the program hangs and does not open a window.
I'm on wayland (sway) if that's relevant.
### Notify maintainers

@andresilva @thedavidmeister @nyanloutre @RaghavSood @th0rgal

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos"`
 - channels(prem): `"nixos-22.05pre335501.c71f061c68b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152423
