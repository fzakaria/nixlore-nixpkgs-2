From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.5.4 -> 0.5.7
Date: Tue, 04 Jan 2022 02:38:23 +0000
Message-ID: <152790.r843161818@nixpkgs.nixlore.dev>
In-Reply-To: <152790@nixpkgs.nixlore.dev>
References: <152790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152790#pullrequestreview-843161818
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Nadrieril I think this does not launch. https://github.com/logseq/logseq/commit/3aadda4303b7f0fb0b533b53b3daf2ead8449071 downgraded electron and maybe we need to pin electron to 15 again.
```
App threw an error during load
Error: The module '/nix/store/dqdarbpk5hhc72dpqncn9sgk2vsj1aja-logseq-0.5.7/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 98. This version of Node.js requires
NODE_MODULE_VERSION 99. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:5:1800)
    at Object.Module._extensions..node (node:internal/modules/cjs/loader:1199:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:5:1800)
    at Module.load (node:internal/modules/cjs/loader:988:32)
    at Module._load (node:internal/modules/cjs/loader:829:12)
    at Function.c._load (node:electron/js2c/asar_bundle:5:13331)
    at Module.require (node:internal/modules/cjs/loader:1012:19)
    at require (node:internal/modules/cjs/helpers:94:18)
    at bindings (/nix/store/dqdarbpk5hhc72dpqncn9sgk2vsj1aja-logseq-0.5.7/share/logseq/resources/app/node_modules/bindings/bindings.js:112:48)
    at Object.<anonymous> (/nix/store/dqdarbpk5hhc72dpqncn9sgk2vsj1aja-logseq-0.5.7/share/logseq/resources/app/node_modules/better-sqlite3/lib/database.js:9:24)
A JavaScript error occurred in the main process
```
