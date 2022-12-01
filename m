From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.0 -> 1.6.1
Date: Thu, 01 Dec 2022 14:59:49 +0000
Message-ID: <203918.c1333894594@nixpkgs.nixlore.dev>
In-Reply-To: <203918@nixpkgs.nixlore.dev>
References: <203918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203918#issuecomment-1333894594
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
npm ERR! code 1
npm ERR! git dep preparation failed
npm ERR! command /nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/bin/node /nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/bin/npm-cli.js install --force --cache=/build/cache --prefer-offline=false --prefer-online=false --offline=true --no-progress --no-save --no-audit --include=dev --include=peer --include=optional --no-package-lock-only --no-dry-run
npm ERR! npm verb cli /nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/bin/node /nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/bin/npm-cli.js
npm ERR! npm info using npm@8.19.2
npm ERR! npm info using node@v16.18.1
npm ERR! npm timing npm:load:whichnode Completed in 1ms
npm ERR! npm timing config:load:defaults Completed in 1ms
npm ERR! npm timing config:load:file:/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/npmrc Completed in 0ms
npm ERR! npm timing config:load:builtin Completed in 0ms
npm ERR! npm timing config:load:cli Completed in 3ms
npm ERR! npm timing config:load:env Completed in 1ms
npm ERR! npm timing config:load:file:/build/cache/_cacache/tmp/git-cloneVBmpEO/.npmrc Completed in 0ms
npm ERR! npm timing config:load:project Completed in 4ms
npm ERR! npm timing config:load:file:/build/.npmrc Completed in 3ms
npm ERR! npm timing config:load:user Completed in 3ms
npm ERR! npm timing config:load:file:/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/etc/npmrc Completed in 0ms
npm ERR! npm timing config:load:global Completed in 0ms
npm ERR! npm timing config:load:validate Completed in 1ms
npm ERR! npm timing config:load:credentials Completed in 1ms
npm ERR! npm timing config:load:setEnvs Completed in 0ms
npm ERR! npm timing config:load Completed in 15ms
npm ERR! npm timing npm:load:configload Completed in 15ms
npm ERR! npm timing npm:load:mkdirpcache Completed in 1ms
npm ERR! npm timing npm:load:mkdirplogs Completed in 0ms
npm ERR! npm verb title npm install
npm ERR! npm verb argv "install" "--force" "--cache" "/build/cache" "--prefer-offline" "false" "--prefer-online" "false" "--offline" "true" "--no-progress" "--no-save" "--no-audit" "--include" "dev" "--include" "peer" "--include" "optional" "--no-package-lock-only" "--no-dry-run"
npm ERR! npm timing npm:load:setTitle Completed in 1ms
npm ERR! npm timing config:load:flatten Completed in 3ms
npm ERR! npm timing npm:load:display Completed in 5ms
npm ERR! npm verb logfile logs-max:10 dir:/build/cache/_logs
npm ERR! npm verb logfile /build/cache/_logs/2022-12-01T14_58_06_455Z-debug-0.log
npm ERR! npm timing npm:load:logFile Completed in 4ms
npm ERR! npm timing npm:load:timers Completed in 0ms
npm ERR! npm timing npm:load:configScope Completed in 1ms
npm ERR! npm WARN using --force Recommended protections disabled.
npm ERR! npm timing npm:load Completed in 29ms
npm ERR! npm timing arborist:ctor Completed in 2ms
npm ERR! npm timing arborist:ctor Completed in 1ms
npm ERR! npm timing idealTree:init Completed in 13ms
npm ERR! npm timing idealTree:userRequests Completed in 0ms
npm ERR! npm timing idealTree:#root Completed in 44ms
npm ERR! npm timing idealTree:node_modules/assume Completed in 0ms
npm ERR! npm timing idealTree:node_modules/cross-spawn Completed in 1ms
npm ERR! npm timing idealTree:node_modules/istanbul Completed in 0ms
npm ERR! npm timing idealTree:node_modules/mocha Completed in 0ms
npm ERR! npm timing idealTree:node_modules/pre-commit Completed in 0ms
npm ERR! npm timing idealTree:node_modules/which Completed in 0ms
npm ERR! npm timing idealTree:buildDeps Completed in 46ms
npm ERR! npm timing idealTree:fixDepFlags Completed in 1ms
npm ERR! npm timing idealTree Completed in 62ms
npm ERR! npm timing command:install Completed in 69ms
npm ERR! npm verb stack Error: request to https://registry.npmjs.org/assume failed: cache mode is 'only-if-cached' but no cached response is available.
npm ERR! npm verb stack     at cacheFetch (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
npm ERR! npm verb stack     at async fetch (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:98:7)
npm ERR! npm verb stack     at async RegistryFetcher.packument (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/pacote/lib/registry.js:92:19)
npm ERR! npm verb stack     at async RegistryFetcher.manifest (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/pacote/lib/registry.js:124:23)
npm ERR! npm verb stack     at async Arborist.[nodeFromEdge] (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:1061:19)
npm ERR! npm verb stack     at async Arborist.[buildDepStep] (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:930:11)
npm ERR! npm verb stack     at async Arborist.buildIdealTree (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:211:7)
npm ERR! npm verb stack     at async Promise.all (index 1)
npm ERR! npm verb stack     at async Arborist.reify (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/reify.js:153:5)
npm ERR! npm verb stack     at async Install.exec (/nix/store/0l5yh0rdzibk8arj9c8gzy1570jkc3vf-nodejs-16.18.1/lib/node_modules/npm/lib/commands/install.js:145:5)
npm ERR! npm verb cwd /build/cache/_cacache/tmp/git-cloneVBmpEO
npm ERR! npm verb Linux 5.15.0-53-generic
npm ERR! npm verb node v16.18.1
npm ERR! npm verb npm  v8.19.2
npm ERR! npm ERR! code ENOTCACHED
npm ERR! npm ERR! request to https://registry.npmjs.org/assume failed: cache mode is 'only-if-cached' but no cached response is available.
npm ERR! npm verb exit 1
npm ERR! npm timing npm Completed in 190ms
npm ERR! npm verb unfinished npm timer reify 1669906686575
npm ERR! npm verb unfinished npm timer reify:loadTrees 1669906686578
npm ERR! npm verb code 1
npm ERR!
npm ERR! npm ERR! A complete log of this run can be found in:
npm ERR! npm ERR!     /build/cache/_logs/2022-12-01T14_58_06_455Z-debug-0.log
npm verb exit 1
npm timing npm Completed in 13572ms
npm verb unfinished npm timer reify 1669906678788
npm verb unfinished npm timer reify:unpack 1669906679128
npm verb unfinished npm timer reifyNode:node_modules/pre-commit 1669906679144
npm verb unfinished npm timer reifyNode:node_modules/electron-notarize 1669906679163
npm verb code 1
```
