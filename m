From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 2.1.2 -> 3.1.0-canary.4
Date: Wed, 24 Jun 2020 21:14:50 +0000
Message-ID: <91153.c649075360@nixpkgs.nixlore.dev>
In-Reply-To: <91153@nixpkgs.nixlore.dev>
References: <91153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91153#issuecomment-649075360
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pradyuman I'm still unable to start `hyper`, I have more output this time, but the error appears to be the same.

Expand output
```shell
[nix-shell:~/.cache/nixpkgs-review/pr-91153-6]$ hyper
Error: Cannot find module 'native-reg'
Require stack:
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/utils/cli-install.js
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/index.js
-
    at Module._resolveFilename (internal/modules/cjs/loader.js:717:15)
    at Function../lib/common/reset-search-paths.ts.Module._resolveFilename (electron/js2c/browser_init.js:7646:16)
    at Module._load (internal/modules/cjs/loader.js:622:27)
    at Module._load (electron/js2c/asar.js:717:26)
    at Function.Module._load (electron/js2c/asar.js:717:26)
    at Function._load (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/plugins.js:82:37)
    at Module.require (internal/modules/cjs/loader.js:775:19)
    at require (internal/modules/cjs/helpers.js:68:18)
    at Object.<anonymous> (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/utils/cli-install.js:13:20)
    at Module._compile (internal/modules/cjs/loader.js:880:30) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/utils/cli-install.js',
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/index.js',
    undefined
  ]
}
(electron) 'getName function' is deprecated and will be removed. Please use 'name property' instead.
innerError Error: Cannot find module '../build/Debug/pty.node'
Require stack:
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/index.js
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/session.js
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/ui/window.js
- /nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/index.js
-
    at Module._resolveFilename (internal/modules/cjs/loader.js:717:15)
    at Function../lib/common/reset-search-paths.ts.Module._resolveFilename (electron/js2c/browser_init.js:7646:16)
    at Module._load (internal/modules/cjs/loader.js:622:27)
    at Module._load (electron/js2c/asar.js:717:26)
    at Function.Module._load (electron/js2c/asar.js:717:26)
    at Function._load (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/plugins.js:82:37)
    at Module.require (internal/modules/cjs/loader.js:775:19)
    at require (internal/modules/cjs/helpers.js:68:18)
    at Object.<anonymous> (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js:30:15)
    at Module._compile (internal/modules/cjs/loader.js:880:30) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js',
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/node_modules/node-pty/lib/index.js',
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/session.js',
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/ui/window.js',
    '/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/index.js',
    undefined
  ]
}
A JavaScript error occurred in the main process
Uncaught Exception:
Error: `node-pty` failed to load. Typically this means that it was built incorrectly. Please check the `readme.md` to more info.
    at createNodePtyError (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/session.js:19:34)
    at Object.<anonymous> (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/session.js:25:11)
    at Module._compile (internal/modules/cjs/loader.js:880:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:892:10)
    at Module.load (internal/modules/cjs/loader.js:735:32)
    at Module._load (internal/modules/cjs/loader.js:648:12)
    at Module._load (electron/js2c/asar.js:717:26)
    at Function.Module._load (electron/js2c/asar.js:717:26)
    at Function._load (/nix/store/ch1b5ygxrrc749j07a9rrf5rwvngbhp4-hyper-3.1.0-canary.4/opt/Hyper/resources/app.asar/plugins.js:82:37)
    at Module.require (internal/modules/cjs/loader.js:775:19)
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
^C
```
