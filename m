From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] near-cli: use mkYarnPackage
Date: Sun, 10 Sep 2023 03:00:55 +0000
Message-ID: <254319.r1618712735@nixpkgs.nixlore.dev>
In-Reply-To: <254319@nixpkgs.nixlore.dev>
References: <254319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254319#pullrequestreview-1618712735
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be working for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-254319-1]$ near 
node:internal/modules/cjs/loader:1080
  throw err;
  ^

Error: Cannot find module 'flagged-respawn'
Require stack:
- /nix/store/l3adjz7x6d3sxf4warnjdw2br4j7b6fk-near-cli-3.4.2/lib/node_modules/near-cli/bin/near
    at Module._resolveFilename (node:internal/modules/cjs/loader:1077:15)
    at Module._load (node:internal/modules/cjs/loader:922:27)
    at Module.require (node:internal/modules/cjs/loader:1143:19)
    at require (node:internal/modules/cjs/helpers:121:18)
    at Object.<anonymous> (/nix/store/l3adjz7x6d3sxf4warnjdw2br4j7b6fk-near-cli-3.4.2/lib/node_modules/near-cli/bin/near:2:24)
    at Module._compile (node:internal/modules/cjs/loader:1256:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
    at Module.load (node:internal/modules/cjs/loader:1119:32)
    at Module._load (node:internal/modules/cjs/loader:960:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/l3adjz7x6d3sxf4warnjdw2br4j7b6fk-near-cli-3.4.2/lib/node_modules/near-cli/bin/near'
  ]
}

Node.js v18.17.1
```
