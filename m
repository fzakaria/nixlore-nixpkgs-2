From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: added ts-node
Date: Thu, 06 Jan 2022 23:52:51 +0000
Message-ID: <144802.c1007022642@nixpkgs.nixlore.dev>
In-Reply-To: <144802@nixpkgs.nixlore.dev>
References: <144802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144802#issuecomment-1007022642
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to run it, I get following error:
```
$ ts-node
tinternal/modules/cjs/loader.js:905
  throw err;
  ^

Error: Cannot find module 'typescript'
Require stack:
- /nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/index.js
- /nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/repl.js
- /nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/bin.js
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:902:15)
    at Function.resolve (internal/modules/cjs/helpers.js:99:19)
    at loadCompiler (/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/index.js:176:34)
    at create (/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/index.js:183:28)
    at register (/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/index.js:150:19)
    at main (/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/bin.js:180:42)
    at Object.<anonymous> (/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/bin.js:351:5)
    at Module._compile (internal/modules/cjs/loader.js:1085:14)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1114:10)
    at Module.load (internal/modules/cjs/loader.js:950:32) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/index.js',
    '/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/repl.js',
    '/nix/store/aa0zxgwg0llvjxknhhl7g8l5lbl8pigd-ts-node-10.4.0/lib/node_modules/ts-node/dist/bin.js'
  ]
}
```
I would like to use ts-node to probably run nocodb which I try to package in this draft pr https://github.com/NixOS/nixpkgs/pull/153749
