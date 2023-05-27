From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome SIGTRAP when a window is moved in the activities view
Date: Sat, 27 May 2023 10:54:02 +0000
Message-ID: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gnome SIGTRAPs when a window is dragged around in the activities view

### Steps To Reproduce
Steps to reproduce the behavior:
1. run gnome
3. open some windows
4. move them around (perhaps between monitors)
5. ...
6. most of the time (its not 100% consistent) gnome-shell will SIGTRAP and restart

### Expected behavior
Not that

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The system is "chronos" on this system flake:

https://github.com/Sciencentistguy/nixfiles/commit/2128635bc8a7c021dba2d2083d72e9d640b41bc7

### Notify maintainers
@NixOS/gnome 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.11 (Tapir), 23.11.20230525.21eb6c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234408
