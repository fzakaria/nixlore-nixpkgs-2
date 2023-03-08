From: "AsterLenas" <AsterLenas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xrandr: Configure crtc 0 failed
Date: Wed, 08 Mar 2023 18:14:06 +0000
Message-ID: <220182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220182
X-GitHub-Login: AsterLenas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The screenresolution of my Laptops built-in monitor fails to change by xrandr, after the upgrading the system today

### Steps To Reproduce
Steps to reproduce the behavior:
1. run xrandr --output eDP-1 --mode [any pre-available]
2. get output xrandr: Configure crtc 0 failed

### Expected behavior
Screen resolution changes

### Screenshots
![image](https://user-images.githubusercontent.com/42203133/223794279-1d94bdc1-a630-4eb8-8eee-b2e5af37c3b1.png)
![image](https://user-images.githubusercontent.com/42203133/223794886-952f20f2-54e3-4381-9d03-e5d071b1a77e.png)

### Additional context
none

### Notify maintainers

according to search.nixos.org there are no maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.15, NixOS, 23.05 (Stoat), 23.05pre461219.c707238dc26`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220182
