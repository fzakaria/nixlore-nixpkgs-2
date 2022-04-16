From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon desktop: cannot install or update user-installed applets, desklets, extensions, ...
Date: Sat, 16 Apr 2022 13:56:48 +0000
Message-ID: <168924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168924
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have user-installed Cinnamon applets, desklets, extensions, themes, which have been installed in the home folder by a different OS (as far as i remember). Many of them work under NixOS (some do not: #129963). However, i cannot update them. When i try, i get the message:

> No such file or directory: 'msgfmt'

The same happens if i try to install a new applet.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up Cinnamon desktop on NixOS and log in.
2. Try to install an applet.

### Expected behavior
Should be able to install and update user-installed applets, desklets, extensions, themes.

### Screenshots
![Screenshot_2022-04-16_15-36-35](https://user-images.githubusercontent.com/712698/163677481-33c79005-5007-4ecb-b088-d708d53771a2.png)

### Additional context
I am just beginning to switch over to Cinnamon from GNOME 3 (having been fed up with GNOME, especially under NixOS).

### Notify maintainers
@mkg20001 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.110, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.11.337053.2f06b87f64b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168924
