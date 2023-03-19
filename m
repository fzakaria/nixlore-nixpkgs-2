From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop is broken on Wayland
Date: Sun, 19 Mar 2023 16:42:05 +0000
Message-ID: <222043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222043
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS unstable is affected by https://github.com/signalapp/Signal-Desktop/issues/6247 on Wayland.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run signal-desktop on Wayland.

### Expected behavior

No crash.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/prj7h0cg3vwbzds64hwh6bcwf62sakch-nixpkgs-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222043
