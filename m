From: "A-Walrus" <A-Walrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicate desktop items for prusa-slicer
Date: Sat, 20 Aug 2022 14:06:40 +0000
Message-ID: <187604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187604
X-GitHub-Login: A-Walrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
The prusa-slicer package has duplicate desktop files


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `prusa-slicer` package
2. Notice there are duplicate icons in menus
3. 

### Expected behavior
There should only be one of each desktop file: Gcode viewer and slicer. Instead there are two of each.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/58790821/185749797-9b94475f-cd80-42cc-aa2b-7a6d6cb0ebf0.png)


### Additional context
```
/nix/store/gf80b3hykw31mkf08kndf52nq2z8swy0-prusa-slicer-2.4.2/share/applications $ ls
prusa-gcodeviewer.desktop  PrusaGcodeviewer.desktop  prusa-slicer.desktop  PrusaSlicer.desktop
```

### Notify maintainers
@Moredread 
@thorstenweber83

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2568.9b9f4bb4e11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(guy): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187604
