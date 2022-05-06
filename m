From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwbuilder fails to start on sway/wayland
Date: Fri, 06 May 2022 18:21:31 +0000
Message-ID: <171845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171845
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs='https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz' -p fwbuilder`
2. `fwbuilder`

### Expected behavior
fwbuilder to start

### Additional context
```shell
Firewall Builder GUI 6.0.0-rc1
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: Job 1, 'QT_QPA_PLATFORM=wayland fwbuild…' terminated by signal SIGABRT (Abort)
```
### Notify maintainers

@elatov

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(anthonyjrabbito): `"latest-22.05pre369988.1ffba9f2f68, nixos-21.11.337114.9887f024766"`
 - nixpkgs: `/nix/store/2kbknm840iwba2rdx11n5vmki7qka6hm-source
```
nixpkgs @ `384d446910801ac29070cac4765761caba15fcd0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171845
