From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Fri, 01 Jan 2021 04:33:02 +0000
Message-ID: <101628.c753253005@nixpkgs.nixlore.dev>
In-Reply-To: <101628@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#issuecomment-753253005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 101628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- code-server

did a nix-collect-garbage before and the disk has over 100GB free.
```
  [2/4] Fetching packages...                                                                                                                                                                  error Could not write file "/tmp/nix-build-code-server-3.6.0-x86_64-linux-yarn-cache.drv-0/source/lib/vscode/build/yarn-error.log": "ENOSPC: no space left on device, open '/tmp/nix-build-code-server-3.6.0-x86_64-linux-yarn-cache.drv-0/source/lib/vscode/build/yarn-error.log'"                                                                                                     error An unexpected error occurred: "ENOSPC: no space left on device, mkdir '/tmp/nix-build-code-server-3.6.0-x86_64-linux-yarn-cache.drv-0/source/.cache/yarn/v6/npm-node-abort-controller-1.0.4-4095e41d58b2fae169d2f9892904d603e11c7a39-integrity'".                                                                                                                                 info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.                                                                                                    yarn install v1.22.10                                                                                                                                                                       [1/4] Resolving packages...                                                                                                                                                                 [2/4] Fetching packages...                                                                                                                                                                  error Could not write file "/tmp/nix-build-code-server-3.6.0-x86_64-linux-yarn-cache.drv-0/source/lib/vscode/build/lib/watch/yarn-error.log": "ENOSPC: no space left on device, open '/tmp/nix-build-code-server-3.6.0-x86_64-linux-yarn-cache.drv-0/source/lib/vscode/build/lib/watch/yarn-error.log'"                                                                                 error An unexpected error occurred: "ENOSPC: no space left on device, mkdir '/tmp/nix-build-code-server-3.6.0-x86_64-linux-yarn-cache.drv-0/source/.cache/yarn/v6/npm-vscode-gulp-watch-5.0.2-0060ba8d091284a6fbd7e608aa318a9c1d73b840-integrity'".                                                                                                                                     info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.                                                                                                  cannot build derivation '/nix/store/2qs60rs4rirkb3sv770h54xl289wb34c-code-server-3.6.0.drv': 1 dependencies couldn't be built                                                               cannot build derivation '/nix/store/znzi3rg1z5qfcq6xr9w5hdrw6bw4q95w-env.drv': 1 dependencies couldn't be built 
  ```
