From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chirp: Crash on opening or saving files
Date: Sun, 16 Apr 2023 20:06:50 +0000
Message-ID: <226524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226524
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using the file manager in chirp (specifically the version used in nixpkgs-unstable) causes the program to crash


Console errors:
```
(chirp:1302680): GLib-GIO-ERROR **: 16:10:18.314: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```
Similar issues seem to have been fixed with wrapGAppsHook, but I can't seem to figure it out.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `chirp` from nixpkgs-unstable
2. Try to open a file via the file->open dialogue, or try to save a file.

### Expected behavior
The program does not crash, allows file saving and loading.

### Notify maintainers
None listed so pinging last few contributors:
@mrene @wegank @pkharvey @greizgh 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.23, NixOS, 22.11 (Raccoon), 22.11.20230414.fda0d99`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/791ch44m51d5q00aa6fp9bq3mzfr3gr1-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226524
