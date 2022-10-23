From: "moncheeta" <moncheeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lunar Client Blank Window
Date: Sun, 23 Oct 2022 17:24:06 +0000
Message-ID: <197397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197397
X-GitHub-Login: moncheeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A blank window appears when launching Lunar Client.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Lunar Client from a terminal(to see the messages)

You should see the below messages appear in your terminal.
```
(node:2) DeprecationWarning: file property is deprecated and will be removed in v5.
(Use `lunarclient --trace-deprecation ...` to show where the warning was created)
12:15:34.678 › Failed to start IPC server: Port not available.
12:15:34.680 › Will try again in 30 seconds.
Gtk-Message: 12:15:34.704: Failed to load module "colorreload-gtk-module"
12:15:34.746 (autoUpdater) › Checking for update
12:15:35.251 (autoUpdater) › Found version 2.13.0 (url: Lunar Client-2.13.0.AppImage)
12:15:35.266 (autoUpdater) › Downloading update from Lunar Client-2.13.0.AppImage
12:15:35.267 (autoUpdater) › updater cache dir: /home/moncheeta/.cache/lunarclient-updater
12:15:35.297 (autoUpdater) › Error: Error: APPIMAGE env is not defined
    at newError (/nix/store/0fldzfhzgly354vgnwmgzymcgzkjalbi-lunar-client-extracted/resources/app.asar/node_modules/builder-util-runtime/src/index.ts:29:17)
    at Object.task (/nix/store/0fldzfhzgly354vgnwmgzymcgzkjalbi-lunar-client-extracted/resources/app.asar/node_modules/electron-updater/src/AppImageUpdater.ts:42:17)
    at AppImageUpdater.executeDownload (/nix/store/0fldzfhzgly354vgnwmgzymcgzkjalbi-lunar-client-extracted/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:617:25)
(node:2) UnhandledPromiseRejectionWarning: Error: APPIMAGE env is not defined
    at newError (/nix/store/0fldzfhzgly354vgnwmgzymcgzkjalbi-lunar-client-extracted/resources/app.asar/node_modules/builder-util-runtime/src/index.ts:29:17)
    at Object.task (/nix/store/0fldzfhzgly354vgnwmgzymcgzkjalbi-lunar-client-extracted/resources/app.asar/node_modules/electron-updater/src/AppImageUpdater.ts:42:17)
    at AppImageUpdater.executeDownload (/nix/store/0fldzfhzgly354vgnwmgzymcgzkjalbi-lunar-client-extracted/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:617:25)
(node:2) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
(node:2) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
```
After that message, lunar client continues to print out the below in the terminal.
```
12:16:04.702               › Failed to start IPC server: Port not available.
12:16:04.702               › Will try again in 30 seconds.
```

### Expected behavior
Lunar Client is supposed to launch properly.

### Notify maintainers
@zyansheep
@Technical27 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11.20220911.c97e777`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(moncheeta): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197397
