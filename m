From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs failed to build on aarch64-darwin on Hydra
Date: Wed, 28 Sep 2022 13:06:09 +0000
Message-ID: <193331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193331
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin

### Build log

https://hydra.nixos.org/build/192112101/nixlog/1
```
patching script interpreter paths in /nix/store/dy8pai2l7g6rjrlsh9jp68lzbw0z846k-nodejs-18.9.1
...
/nix/store/dy8pai2l7g6rjrlsh9jp68lzbw0z846k-nodejs-18.9.1/lib/node_modules/npm/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dy8pai2l7g6rjrlsh9jp68lzbw0z846k-nodejs-18.9.1/bin/node"
/nix/store/dy8pai2l7g6rjrlsh9jp68lzbw0z846k-nodejs-18.9.1/lib/node_modules/npm/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dy8pai2l7g6rjrlsh9jp68lzbw0z846k-nodejs-18.9.1/bin/node"
/private/tmp/nix-build-nodejs-18.9.1.drv-0/node-v18.9.1/out/Release/obj.target /private/tmp/nix-build-nodejs-18.9.1.drv-0/node-v18.9.1
ar: /nix/store/bhvyx83p8v2rizkl9b4vgv1plcrqglhq-nodejs-18.9.1-libv8/lib/libv8.a: No space left on device
```
### Additional context

### Notify maintainers

### Metadata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193331
