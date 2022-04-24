From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polymc fails to run game
Date: Sun, 24 Apr 2022 17:29:03 +0000
Message-ID: <170116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170116
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The game fails to load and complains about drivers (see screenshot).
The issue occurred when I upgraded from 1ffba9f2f683063c2b14c9f4d12c55ad5f4ed887 (previous nixos-unstable) to bc41b01dd7a9fdffd32d9b03806798797532a5fe (current nixos-unstable)

### Steps To Reproduce
Steps to reproduce the behavior:
1. launch polymc
2. launch minecraft 1.18.2

I also tested 1.17,1 and 1.16.5 and they all fail with the same error

### Expected behavior
Game runs

### Screenshots
![Screenshot from 2022-04-24 13-18-00](https://user-images.githubusercontent.com/53281855/164988447-c4ad790d-4060-4f38-9ccc-de6a44cd43ed.png)

### Additional context
I am currently running kdegear 22.04 but I doubt that would cause this error (hopefully)

### Notify maintainers

@starcraft66 @cleverca22

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05.20220423.bc41b01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(root): `""`
 - channels(joshua): `""`
 - nixpkgs: `/nix/store/j1mkhrm74wakc72a09v8p326nx2ihkj5-q0505bzazqh1kxknv0bjy6szp85niz7z-nixpkgs-patched-bc41b01`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170116
