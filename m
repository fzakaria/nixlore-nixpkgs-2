From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stretchly is out of date
Date: Tue, 13 Apr 2021 03:19:59 +0000
Message-ID: <119283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119283
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: stretchly

current version: 1.2.0
desired version: 1.5.0

###### Notify maintainers

maintainers: @1000101

###### Note for maintainers

I have tried to update this myself by simply changing the version number and hash, but I get the following error on running `stretchly`:
```bash
App threw an error during load
Error: No such module was linked: electron_common_v8_util
    at process._linkedBinding (internal/bootstrap/loaders.js:118:34)
    at Object.getElectronBinding (/nix/store/6pw7n55am9y1d2z5wg758cmklr2cicbj-stretchly-1.5.0/share/stretchly/app.asar/node_modules/@electron/remote/dist/src/common/get-electron-binding.js:6:24)
    at Object.<anonymous> (/nix/store/6pw7n55am9y1d2z5wg758cmklr2cicbj-stretchly-1.5.0/share/stretchly/app.asar/node_modules/@electron/remote/dist/src/main/server.js:12:39)
    at Module._compile (internal/modules/cjs/loader.js:968:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:986:10)
    at Module.load (internal/modules/cjs/loader.js:816:32)
    at Module._load (internal/modules/cjs/loader.js:728:14)
    at Function.Module._load (electron/js2c/asar.js:748:26)
    at Module.require (internal/modules/cjs/loader.js:853:19)
    at require (internal/modules/cjs/helpers.js:74:18)
15:16:16.683 › Error: No such module was linked: electron_common_v8_util
    at process._linkedBinding (internal/bootstrap/loaders.js:118:34)
    at Object.getElectronBinding (/nix/store/6pw7n55am9y1d2z5wg758cmklr2cicbj-stretchly-1.5.0/share/stretchly/app.asar/node_modules/@electron/remote/dist/src/common/get-electron-binding.js:6:24)
    at Object.<anonymous> (/nix/store/6pw7n55am9y1d2z5wg758cmklr2cicbj-stretchly-1.5.0/share/stretchly/app.asar/node_modules/@electron/remote/dist/src/main/server.js:12:39)
    at Module._compile (internal/modules/cjs/loader.js:968:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:986:10)
    at Module.load (internal/modules/cjs/loader.js:816:32)
    at Module._load (internal/modules/cjs/loader.js:728:14)
    at Function.Module._load (electron/js2c/asar.js:748:26)
    at Module.require (internal/modules/cjs/loader.js:853:19)
    at require (internal/modules/cjs/helpers.js:74:18)
electron/js2c/browser_init.js:846
    throw new Error('dialog module can only be used after app is ready');
    ^

Error: dialog module can only be used after app is ready
    at checkAppInitialized (electron/js2c/browser_init.js:846:11)
    at messageBox (electron/js2c/browser_init.js:935:3)
    at Object.showMessageBox (electron/js2c/browser_init.js:1029:12)
    at process.<anonymous> (/nix/store/6pw7n55am9y1d2z5wg758cmklr2cicbj-stretchly-1.5.0/share/stretchly/app.asar/main.js:15:10)
    at process.emit (events.js:215:7)
    at process._fatalException (internal/process/execution.js:150:25)
```
There have been various updates to stretchly between 1.2.0 and 1.5.0 (e.g. one minor but annoying issue fixed after 1.2.0 is described at https://github.com/hovancik/stretchly/issues/777)

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119283
