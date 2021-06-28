From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice-bin: Fail to start on Wayland, could not load plugin "wayland-egl"
Date: Mon, 28 Jun 2021 07:37:49 +0000
Message-ID: <128485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128485
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to launch ``onlyoffice-bin`` on ``sway`` fails with the message:
```
This application failed to start because it could not find or load the Qt platform plugin "wayland-egl"
in "".

Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.

Reinstalling the application may fix this problem.
fish: Job 1, 'onlyoffice-desktopeditors' terminated by signal SIGABRT (Abort)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install: ``nix-env -iA nixos.onlyoffice-bin``
2. Run: ``onlyoffice-desktopeditors``

**Expected behavior**
Onlyoffice should be able to run on Wayland

**Notify maintainers**
@nh2 @GTrunSec 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1205.b72bde7c4a1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1205.b72bde7c4a1, nixos-unstable-21.11pre297796.e1f8852faac"`
 - channels(onny): `"nixos-20.09.4159.a7064e23973, nixos-unstable-21.05pre290427.673aea9f84c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128485
