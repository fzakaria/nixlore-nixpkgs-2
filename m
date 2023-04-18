From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: genymotion failed to start
Date: Tue, 18 Apr 2023 14:39:49 +0000
Message-ID: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
 ~/C/nixos-config   *~…  genymotion                                                                                                                                                     
Logging activities to file: /home/yswtrue/.Genymobile/genymotion.log
2023-04-18T22:29:59+08:00 [genymotion:1929140] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

fish: Job 1, 'genymotion' terminated by signal SIGABRT (Abort)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11-zen1, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/s4p87579bdd76ig36jlywil0i8nc0qbd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226867
