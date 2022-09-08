From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] hedgedoc: 1.9.0 -> 1.9.4
Date: Thu, 08 Sep 2022 18:15:34 +0000
Message-ID: <190340.c1241065497@nixpkgs.nixlore.dev>
In-Reply-To: <190340@nixpkgs.nixlore.dev>
References: <190340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190340#issuecomment-1241065497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something in mkYarnPackage? Bit out of my knowledge area.

```
warning Error running install script for optional dependency: "/build/node_modules/bufferutil: Command failed.
Exit code: 127
Command: node-gyp-build
Arguments: 
Directory: /build/node_modules/bufferutil
Output:
/bin/sh: node-gyp-build: not found"
info This module is OPTIONAL, you can safely ignore this error
error /build/node_modules/sqlite3: Command failed.
Exit code: 127
Command: node-pre-gyp install --fallback-to-build
Arguments: 
Directory: /build/node_modules/sqlite3
Output:
/bin/sh: node-pre-gyp: not found
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
warning Error running install script for optional dependency: "/build/node_modules/utf-8-validate: Command failed.
Exit code: 127
Command: node-gyp-build
Arguments: 
Directory: /build/node_modules/utf-8-validate
Output:
/bin/sh: node-gyp-build: not found"
info This module is OPTIONAL, you can safely ignore this error
error: builder for '/nix/store/4vqbnzf5zla0zcsm2w8dn8jdsp5bxj7n-HedgeDoc-modules-1.9.4.drv' failed with exit code 127;
```
