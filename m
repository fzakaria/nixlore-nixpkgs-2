From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.0.16 -> 0.1.0
Date: Fri, 28 May 2021 10:14:20 +0000
Message-ID: <124434.c850312638@nixpkgs.nixlore.dev>
In-Reply-To: <124434@nixpkgs.nixlore.dev>
References: <124434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124434#issuecomment-850312638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
...ew/pr-124434]$ ./results/logseq/bin/logseq 
App threw an error during load
Error: The module '/nix/store/cya8hj5aab6cdnbnqy2wkr902zgjhkjd-logseq-0.1.0/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 87. This version of Node.js requires
NODE_MODULE_VERSION 85. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
    at process.func [as dlopen] (electron/js2c/asar_bundle.js:5:1812)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1203:18)
    at Object.func [as .node] (electron/js2c/asar_bundle.js:5:1812)
    at Module.load (internal/modules/cjs/loader.js:992:32)
    at Module._load (internal/modules/cjs/loader.js:885:14)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12633)
    at Module.require (internal/modules/cjs/loader.js:1032:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at bindings (/nix/store/cya8hj5aab6cdnbnqy2wkr902zgjhkjd-logseq-0.1.0/share/logseq/resources/app/node_modules/bindings/bindings.js:112:48)
    at Object.<anonymous> (/nix/store/cya8hj5aab6cdnbnqy2wkr902zgjhkjd-logseq-0.1.0/share/logseq/resources/app/node_modules/better-sqlite3/lib/database.js:9:24)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: The module '/nix/store/cya8hj5aab6cdnbnqy2wkr902zgjhkjd-logseq-0.1.0/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 87. This version of Node.js requires
NODE_MODULE_VERSION 85. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
    at process.func [as dlopen] (electron/js2c/asar_bundle.js:5:1812)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1203:18)
    at Object.func [as .node] (electron/js2c/asar_bundle.js:5:1812)
    at Module.load (internal/modules/cjs/loader.js:992:32)
    at Module._load (internal/modules/cjs/loader.js:885:14)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12633)
    at Module.require (internal/modules/cjs/loader.js:1032:19)
    at require (internal/modules/cjs/helpers.js:72:18)
    at bindings (/nix/store/cya8hj5aab6cdnbnqy2wkr902zgjhkjd-logseq-0.1.0/share/logseq/resources/app/node_modules/bindings/bindings.js:112:48)
    at Object.<anonymous> (/nix/store/cya8hj5aab6cdnbnqy2wkr902zgjhkjd-logseq-0.1.0/share/logseq/resources/app/node_modules/better-sqlite3/lib/database.js:9:24)
The futex facility returned an unexpected error code.
Aborted (core dumped)     
```
