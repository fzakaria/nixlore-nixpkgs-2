From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cnsetuputil2 in canon-cups-ufr2 can't find /usr/share/cnsetuputil2/cnsetuputil.ui
Date: Fri, 21 Jan 2022 20:00:01 +0000
Message-ID: <156089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156089
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to launch cnsetuputil2 from the canon UFR 2 driver package, it responds with an error that it is unable to locate the file cnsetuputil.ui

### Steps To Reproduce
Steps to reproduce the behavior:
1. install canon-cups-ufr2
2. /nix/store/<PATH>/bin/cnsetuputil2

### Expected behavior
The program should run

### Additional context
There was a recent update to canon-cups-ufr2 to version 5.40 which introduced cnsetuputil2, but it doesn't work

### Notify maintainers
There are no maintainers, and since I only have a network printer, I can't test the majority of the printers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(douglas): `"home-manager"`
 - channels(root): `"nixos-22.05pre346355.d5dae6569ea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Note, incoming PR that fixes this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156089
