From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.5-2 -> 0.9.6
Date: Tue, 01 Dec 2020 15:32:43 +0000
Message-ID: <105589.c736628627@nixpkgs.nixlore.dev>
In-Reply-To: <105589@nixpkgs.nixlore.dev>
References: <105589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105589#issuecomment-736628627
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh.
Am I doing this right?
```
A JavaScript error occurred in the main process
Uncaught Exception:
Error: The module '/nix/store/v8piyfgrzvvalqhyzn19ib4yc9zf7mkb-1password-0.9.6/share/1password/resources/app.asar.unpacked/index.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 85. This version of Node.js requires
NODE_MODULE_VERSION 80. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
    at process.func [as dlopen] (electron/js2c/asar.js:140:31)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1034:18)
    at Object.func [as .node] (electron/js2c/asar.js:149:18)
    at Module.load (internal/modules/cjs/loader.js:815:32)
    at Module._load (internal/modules/cjs/loader.js:727:14)
    at Function.Module._load (electron/js2c/asar.js:769:28)
    at Module.require (internal/modules/cjs/loader.js:852:19)
    at require (internal/modules/cjs/helpers.js:74:18)
    at Object.<anonymous> (/nix/store/v8piyfgrzvvalqhyzn19ib4yc9zf7mkb-1password-0.9.6/share/1password/resources/app.asar/main.js:2:206308)
    at i (/nix/store/v8piyfgrzvvalqhyzn19ib4yc9zf7mkb-1password-0.9.6/share/1password/resources/app.asar/main.js:2:110)
```
@danieldk @timstott
