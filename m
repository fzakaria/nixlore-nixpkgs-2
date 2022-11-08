From: "jordansissel" <jordansissel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD 0.20.1 crashes on startup
Date: Tue, 08 Nov 2022 00:53:57 +0000
Message-ID: <200116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200116
X-GitHub-Login: jordansissel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

FreeCAD crashes on startup 

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.freecad
2. freecad

### Expected behavior

FreeCAD should start :)

### Screenshots
If applicable, add screenshots to help explain your problem.

```
% freecad
FreeCAD 0.20.1, Libs: 0.20.1RUnknown
© Juergen Riegel, Werner Mayer, Yorik van Havre and others 2001-2022
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.
FreeCAD wouldn't be possible without FreeCAD community.
  #####                 ####  ###   ####  
  #                    #      # #   #   # 
  #     ##  #### ####  #     #   #  #   # 
  ####  # # #  # #  #  #     #####  #   # 
  #     #   #### ####  #    #     # #   # 
  #     #   #    #     #    #     # #   #  ##  ##  ##
  #     #   #### ####   ### #     # ####   ##  ##  ##


(process:235663): Gtk-WARNING **: 16:47:34.232: Locale not supported by C library.
	Using the fallback 'C' locale.
zsh: IOT instruction (core dumped)  freecad
```

### Notify maintainers

@viric @gebner @AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200116
