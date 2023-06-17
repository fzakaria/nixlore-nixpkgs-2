From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Sat, 17 Jun 2023 17:39:24 +0000
Message-ID: <234888.c1595814681@nixpkgs.nixlore.dev>
In-Reply-To: <234888@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#issuecomment-1595814681
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's now broken on darwin 

```
error: builder for '/nix/store/isw32dsxy7pqvg5xh8yckw6fcj7jl16q-vscode-langservers-extracted-4.7.0.drv' failed with exit code 2;
       last 10 log lines:
       > node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1vlb8v8qgcsgahc88dwb76zvqng732vz-nodejs-18.16.0/bin/node"
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > patchPhase completed in 2 minutes 37 seconds
       > configuring
       > no configure script, doing nothing
       > building
       > babel:
       >   --out-dir requires filenames
       For full logs, run 'nix log /nix/store/isw32dsxy7pqvg5xh8yckw6fcj7jl16q-vscode-langservers-extracted-4.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/nvdaiwr73as8ip2jzggb37cxarj9gs2d-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5y61gsjwv0s41a0fyfqrrqpxjb34h18f-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y5nk07c7z3r2ykim8a0kxcafn6h066sw-darwin-system-23.11.20230617.7cc30fd+darwin4.7c16d31.drv' failed to build
```
