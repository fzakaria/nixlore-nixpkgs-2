From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 3.4.0 -> 4.0.0
Date: Sun, 14 Mar 2021 01:28:21 +0000
Message-ID: <115708.c798813746@nixpkgs.nixlore.dev>
In-Reply-To: <115708@nixpkgs.nixlore.dev>
References: <115708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115708#issuecomment-798813746
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
App threw an error during load
Error: Cannot find module 'hazardous'
Require stack:
- /nix/store/mfn7x48njh8d10jcirp8dxanly7ii00f-vieb-4.0.0/libexec/vieb/deps/vieb/app/index.js
- /nix/store/hvblhk8q5vgjcqmidsfzwpfy667plwxp-electron-11.3.0/lib/electron/resources/default_app.asar/main.js
- 
    at Module._resolveFilename (internal/modules/cjs/loader.js:972:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:249:921)
    at Module._load (internal/modules/cjs/loader.js:848:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12738)
    at Module.require (internal/modules/cjs/loader.js:1032:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at Object.<anonymous> (/nix/store/mfn7x48njh8d10jcirp8dxanly7ii00f-vieb-4.0.0/libexec/vieb/deps/vieb/app/index.js:21:1)
    at Module._compile (internal/modules/cjs/loader.js:1152:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1173:10)
    at Module.load (internal/modules/cjs/loader.js:992:32)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: Cannot find module 'hazardous'
Require stack:
- /nix/store/mfn7x48njh8d10jcirp8dxanly7ii00f-vieb-4.0.0/libexec/vieb/deps/vieb/app/index.js
- /nix/store/hvblhk8q5vgjcqmidsfzwpfy667plwxp-electron-11.3.0/lib/electron/resources/default_app.asar/main.js
- 
    at Module._resolveFilename (internal/modules/cjs/loader.js:972:15)
    at Function.n._resolveFilename (electron/js2c/browser_init.js:249:921)
    at Module._load (internal/modules/cjs/loader.js:848:27)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12738)
    at Module.require (internal/modules/cjs/loader.js:1032:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at Object.<anonymous> (/nix/store/mfn7x48njh8d10jcirp8dxanly7ii00f-vieb-4.0.0/libexec/vieb/deps/vieb/app/index.js:21:1)
    at Module._compile (internal/modules/cjs/loader.js:1152:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1173:10)
    at Module.load (internal/modules/cjs/loader.js:992:32)
```
