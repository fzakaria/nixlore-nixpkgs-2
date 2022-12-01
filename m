From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.0 -> 1.6.1
Date: Thu, 01 Dec 2022 14:03:01 +0000
Message-ID: <203918.c1333814330@nixpkgs.nixlore.dev>
In-Reply-To: <203918@nixpkgs.nixlore.dev>
References: <203918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203918#issuecomment-1333814330
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Sorry to bother. Really need help here. I fail to build mongosh with `buildNpmPackage`.

> npm ERR! code 1
npm ERR! git dep preparation failed
npm ERR! command /nix/store/c02blhdvkalplc50qkv65fzxxp7q6s4a-nodejs-16.18.1/bin/node /nix/store/c02blhdvkalplc50qkv65fzxxp7q6s4a-nodejs-16.18.1/lib/node_modules/npm/bin/npm-cli.js install --force --cache=/build/cache --prefer-offline=false --prefer-online=false --offline=true --no-progress --no-save --no-audit --include=dev --include=peer --include=optional --no-package-lock-only --no-dry-run
npm ERR! npm WARN using --force Recommended protections disabled.
npm ERR! npm ERR! code ENOTCACHED
npm ERR! npm ERR! request to https://registry.npmjs.org/assume failed: cache mode is 'only-if-cached' but no cached response is available.
npm ERR!
