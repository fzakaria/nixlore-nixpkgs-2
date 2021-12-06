From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.4.6 -> 0.5.1
Date: Mon, 06 Dec 2021 10:33:28 +0000
Message-ID: <148938.r823783216@nixpkgs.nixlore.dev>
In-Reply-To: <148938@nixpkgs.nixlore.dev>
References: <148938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148938#pullrequestreview-823783216
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Does not launch.~~
```
App threw an error during load
Error: The module '/nix/store/bi5cqd0p0yyj1a9mai7ri23z20sjf3iz-logseq-0.5.1/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 98. This version of Node.js requires
NODE_MODULE_VERSION 89. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
    at process.func [as dlopen] (electron/js2c/asar_bundle.js:5:1846)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1138:18)
    at Object.func [as .node] (electron/js2c/asar_bundle.js:5:1846)
    at Module.load (internal/modules/cjs/loader.js:935:32)
    at Module._load (internal/modules/cjs/loader.js:776:14)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12913)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at bindings (/nix/store/bi5cqd0p0yyj1a9mai7ri23z20sjf3iz-logseq-0.5.1/share/logseq/resources/app/node_modules/bindings/bindings.js:112:48)
    at Object.<anonymous> (/nix/store/bi5cqd0p0yyj1a9mai7ri23z20sjf3iz-logseq-0.5.1/share/logseq/resources/app/node_modules/better-sqlite3/lib/database.js:9:24)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: The module '/nix/store/bi5cqd0p0yyj1a9mai7ri23z20sjf3iz-logseq-0.5.1/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 98. This version of Node.js requires
NODE_MODULE_VERSION 89. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
    at process.func [as dlopen] (electron/js2c/asar_bundle.js:5:1846)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1138:18)
    at Object.func [as .node] (electron/js2c/asar_bundle.js:5:1846)
    at Module.load (internal/modules/cjs/loader.js:935:32)
    at Module._load (internal/modules/cjs/loader.js:776:14)
    at Function.f._load (electron/js2c/asar_bundle.js:5:12913)
    at Module.require (internal/modules/cjs/loader.js:959:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at bindings (/nix/store/bi5cqd0p0yyj1a9mai7ri23z20sjf3iz-logseq-0.5.1/share/logseq/resources/app/node_modules/bindings/bindings.js:112:48)
    at Object.<anonymous> (/nix/store/bi5cqd0p0yyj1a9mai7ri23z20sjf3iz-logseq-0.5.1/share/logseq/resources/app/node_modules/better-sqlite3/lib/database.js:9:24)
```
0.5.1 fixes a potential data loss issue, it will be nice if someone can help bump this package.
