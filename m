From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polychomatic Icon not showing, can click the tiny area for options menu in tray
Date: Sat, 12 Nov 2022 04:37:51 +0000
Message-ID: <200797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200797
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
install old polychromatic config as new one is broken
run polychromatic-tray-applet -v to verify its running
look in bar, nothing is shown although it is running, check discord and steam to make sure bar is working
click to the left of steam where icon should be, have a bout a 1x1 pixel box to click and get the options, but icon is missing.

### Expected behavior
Icon to show up

### Screenshots
![2022:11:11:20:33:07](https://user-images.githubusercontent.com/71910145/201457263-00a145b1-b6a3-4b62-b05a-99865574db09.png)


### Additional context
Add any other context about the problem here.

here is my dot files, and pretty rough flake stuff - hopefully this helps anyone diagnose the issue: https://github.com/jrgiacone/.dotfiles

### Notify maintainers
@evanjs @SuperSandro2000 

I also pushed a pull request to fix the qt error on the current package missing libxcb!

### Metadata

```console
[jrgiacone@nixos:~/flake]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.20221109.872fcee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(jrgiacone): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200797
