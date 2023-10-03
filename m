From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clockify doesn't work - App threw an error during load
Date: Tue, 03 Oct 2023 16:50:11 +0000
Message-ID: <258831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
clockify doesn't work - App threw an error during load
```
[kamilcynk@97a3e1b08:~] clockify 
App threw an error during load
Error: libXss.so.1: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (electron/js2c/asar_bundle.js:5:1812)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1203:18)
    at Object.func [as .node] (electron/js2c/asar_bundle.js:5:2039)
    at Module.load (internal/modules/cjs/loader.js:992:32)
    at Module._load (internal/modules/cjs/loader.js:885:14)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12633)
    at Module.require (internal/modules/cjs/loader.js:1032:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at Object.<anonymous> (/nix/store/ggdazaixnaakj2a3abn2q7k2ycsdwcki-clockify-2.0.3/opt/Clockify/resources/app.asar/node_modules/active-windows/index.js:1:23)
    at Module._compile (internal/modules/cjs/loader.js:1152:30)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: libXss.so.1: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (electron/js2c/asar_bundle.js:5:1812)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1203:18)
    at Object.func [as .node] (electron/js2c/asar_bundle.js:5:2039)
    at Module.load (internal/modules/cjs/loader.js:992:32)
    at Module._load (internal/modules/cjs/loader.js:885:14)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12633)
    at Module.require (internal/modules/cjs/loader.js:1032:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at Object.<anonymous> (/nix/store/ggdazaixnaakj2a3abn2q7k2ycsdwcki-clockify-2.0.3/opt/Clockify/resources/app.asar/node_modules/active-windows/index.js:1:23)
    at Module._compile (internal/modules/cjs/loader.js:1152:30)
```
### Notify maintainers
@P. R. d. O.
@clone.gleeful135+nixpkgs@anonaddy.me
```
[kamilcynk@97a3e1b08:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre530560.f5892ddac112`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[kamilcynk@97a3e1b08:~] gnome-shell --version
GNOME Shell 44.4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258831
