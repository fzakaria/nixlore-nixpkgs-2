From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tutanota: unexpected error
Date: Wed, 15 Mar 2023 21:56:08 +0000
Message-ID: <221379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221379
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Each time I open a Tutanota window, there is an error dialog:
```
An unexpected error occurred. Please try again later.
```
```
Feedback v3.110.0 - Error - UNKNOWN - linux



 Client: linux
 Type: UNKNOWN
 Tutanota version: 3.110.0
 User agent:
Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) tutanota-desktop/3.110.0 Chrome/110.0.5481.104 Electron/23.1.1 Safari/537.36
Error
 Error message: Module did not self-register: '/nix/store/68njn99b2axvxhlbaj3xvbdrxvi54ndb-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
Stacktrace: 
Error: Module did not self-register: '/nix/store/68njn99b2axvxhlbaj3xvbdrxvi54ndb-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar.unpacked/desktop/better_sqlite3.node'.
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:2:1822)
    at Module._extensions..node (node:internal/modules/cjs/loader:1259:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:2:2049)
    at Module.load (node:internal/modules/cjs/loader:1044:32)
    at Module._load (node:internal/modules/cjs/loader:885:12)
    at f._load (node:electron/js2c/asar_bundle:2:13330)
    at Module.require (node:internal/modules/cjs/loader:1068:19)
    at require (node:internal/modules/cjs/helpers:103:18)
    at new Au (/nix/store/68njn99b2axvxhlbaj3xvbdrxvi54ndb-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:131802)
    at Nu.openDb (/nix/store/68njn99b2axvxhlbaj3xvbdrxvi54ndb-tutanota-desktop-3.110.0/share/tutanota-desktop/resources/app.asar/desktop/DesktopMain.js:13:137406)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Tutanota

### Expected behavior
No error dialog

### Screenshots
![image](https://user-images.githubusercontent.com/10415894/225452867-c5fcacbd-83bf-41f2-aa53-cfccbdb9ba7b.png)

### Notify maintainers

@WolfangAukang

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3160.c4aec3c0216`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221379
