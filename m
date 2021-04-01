From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teck-programmer: init at 1.1.1
Date: Thu, 01 Apr 2021 21:53:29 +0000
Message-ID: <118228.c812191828@nixpkgs.nixlore.dev>
In-Reply-To: <118228@nixpkgs.nixlore.dev>
References: <118228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118228#issuecomment-812191828
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review`wise, `netlify-cli` won't build but it's probably not my code's fault

```
> node install.js

Trying to install "esbuild-linux-64" using npm
Failed to install "esbuild-linux-64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false esbuild-linux-64@0.8.57
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/esbuild-linux-64 failed: cache mode is 'only-if-cached' but no cached response available.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2021-04-01T21_50_36_492Z-debug.log

Trying to download "https://registry.npmjs.org/esbuild-linux-64/-/esbuild-linux-64-0.8.57.tgz"
Failed to download "https://registry.npmjs.org/esbuild-linux-64/-/esbuild-linux-64-0.8.57.tgz": getaddrinfo ENOTFOUND registry.npmjs.org
Install unsuccessful
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! esbuild@0.8.57 postinstall: `node install.js`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the esbuild@0.8.57 postinstall script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2021-04-01T21_50_36_690Z-debug.log
