From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc manage_users looks for a git repository, fails to start
Date: Fri, 10 May 2024 04:48:55 +0000
Message-ID: <189213.c2103857242@nixpkgs.nixlore.dev>
In-Reply-To: <189213@nixpkgs.nixlore.dev>
References: <189213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189213#issuecomment-2103857242
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also does not work outside the module with:
```
node:internal/modules/cjs/loader:1146
  throw err;
  ^

Error: Cannot find module '../lib/logger'
Require stack:
- /nix/store/r2zj5v57siavkp0pnlhpsn6d0xk217ma-hedgedoc-1.9.9/bin/.manage_users-wrapped
    at Module._resolveFilename (node:internal/modules/cjs/loader:1143:15)
    at Module._load (node:internal/modules/cjs/loader:984:27)
    at Module.require (node:internal/modules/cjs/loader:1231:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/nix/store/r2zj5v57siavkp0pnlhpsn6d0xk217ma-hedgedoc-1.9.9/bin/.manage_users-wrapped:4:16)
    at Module._compile (node:internal/modules/cjs/loader:1369:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
    at Module.load (node:internal/modules/cjs/loader:1206:32)
    at Module._load (node:internal/modules/cjs/loader:1022:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:135:12) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/r2zj5v57siavkp0pnlhpsn6d0xk217ma-hedgedoc-1.9.9/bin/.manage_users-wrapped'
  ]
}
```
