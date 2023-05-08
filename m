From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: zwave-js-ui
Date: Mon, 08 May 2023 14:09:49 +0000
Message-ID: <230686.c1538426645@nixpkgs.nixlore.dev>
In-Reply-To: <230686@nixpkgs.nixlore.dev>
References: <230686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230686#issuecomment-1538426645
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My unsuccessful attempt at a package: https://github.com/Thra11/nixpkgs/commit/0a7cdd5dafb7e69933661ed17a145bf496f5b996

The error I get when I run `nix build`:
```
/nix/store/hiyvsgkszm1g378yn2d17jckrpmr42zv-yarn2nix-1.0.0/libexec/yarn2nix/node_modules/@yarnpkg/lockfile/index.js:5064
    throw new SyntaxError(`${msg} ${this.token.line}:${this.token.col} in ${this.fileLoc}`);
    ^

SyntaxError: Unknown token: { line: 3, col: 2, type: 'INVALID', value: undefined } 3:2 in lockfile
    at Parser.unexpected (/nix/store/hiyvsgkszm1g378yn2d17jckrpmr42zv-yarn2nix-1.0.0/libexec/yarn2nix/node_modules/@yarnpkg/lockfile/index.js:5064:11)
    at Parser.parse (/nix/store/hiyvsgkszm1g378yn2d17jckrpmr42zv-yarn2nix-1.0.0/libexec/yarn2nix/node_modules/@yarnpkg/lockfile/index.js:5193:14)
    at parse (/nix/store/hiyvsgkszm1g378yn2d17jckrpmr42zv-yarn2nix-1.0.0/libexec/yarn2nix/node_modules/@yarnpkg/lockfile/index.js:5262:17)
    at module.exports.exports.default (/nix/store/hiyvsgkszm1g378yn2d17jckrpmr42zv-yarn2nix-1.0.0/libexec/yarn2nix/node_modules/@yarnpkg/lockfile/index.js:4835:96)
    at Object.<anonymous> (/nix/store/hiyvsgkszm1g378yn2d17jckrpmr42zv-yarn2nix-1.0.0/libexec/yarn2nix/deps/yarn2nix/bin/yarn2nix.js:48:23)
    at Module._compile (node:internal/modules/cjs/loader:1254:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1308:10)
    at Module.load (node:internal/modules/cjs/loader:1117:32)
    at Module._load (node:internal/modules/cjs/loader:958:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12)

Node.js v18.16.0
```
