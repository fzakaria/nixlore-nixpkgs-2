From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foliate fails to open files
Date: Sun, 15 May 2022 17:05:51 +0000
Message-ID: <173166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173166
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The foliate packages errors out when trying to open an e-book file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and run foliate
2. Open a file
3. Observe the error displayed in the GUI.

The console displays this error message:
```
(com.github.johnfactotum.Foliate:223173): Gjs-WARNING **: 12:59:43.117: JS ERROR: Error: Empty Response
_init/<@resource:///com/github/johnfactotum/Foliate/js/epubView.js:623:57
_handleAction@resource:///com/github/johnfactotum/Foliate/js/epubView.js:886:22
_init/<@resource:///com/github/johnfactotum/Foliate/js/epubView.js:617:18
main@resource:///com/github/johnfactotum/Foliate/js/main.js:478:24
run@resource:///org/gnome/gjs/modules/script/package.js:206:19
@/nix/store/mjp6v0fi4bdxwr2xbpcy22810zciza17-foliate-2.6.4/bin/.com.github.johnfactotum.Foliate-wrapped:10:17

```
### Expected behavior
File is opened successfully.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Notify maintainers

@onny

### Metadata
```console
╰─ nix-shell -p nix-info --run "nix-info"                                                                        ─╯
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.8.0, channels(root): "nixos", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173166
