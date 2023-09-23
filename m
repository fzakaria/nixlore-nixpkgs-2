From: "grnqrtr" <grnqrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.pop-shell can't pick "Active Hint Color"
Date: Sat, 23 Sep 2023 12:38:24 +0000
Message-ID: <256889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256889
X-GitHub-Login: grnqrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In pop-shell's tray menu the option "Active Hint Color" doesn't do anything when clicked.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Install & enable pop-shell in GNOME (xserver).
2.  Open pop-shell's tray menu and try clicking "Active Hint Color."

### Expected behavior
A color picker dialog should open to enable the user to select their desired color.

### Additional context
I see that this was an issue in the past (#156033) that got fixed by #158724
In the previous issue both the "Active Hint Color" and the "Floating Window Exceptions" dialog didn't work, but in my case only the "Active Hint Color" is not working.

### Notify maintainers
@genofire

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[grnqrtr@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11pre527133.5ba549eafcf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256889
