From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 13:08:12 +0000
Message-ID: <119319.c818721784@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-818721784
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stevenroose error build:
> 
> ```
> > bcrypt@5.0.1 install /build/node_modules/bcrypt
> > node-pre-gyp install --fallback-to-build
> 
> sh: /build/node_modules/bcrypt/node_modules/.bin/node-pre-gyp: /usr/bin/env: bad interpreter: No such file or directory
> npm ERR! code ELIFECYCLE
> npm ERR! errno 126
> npm ERR! bcrypt@5.0.1 install: `node-pre-gyp install --fallback-to-build`
> npm ERR! Exit status 126
> npm ERR!
> npm ERR! Failed at the bcrypt@5.0.1 install script.
> npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
> 
> npm ERR! A complete log of this run can be found in:
> npm ERR!     /build/yarn_home/.npm/_logs/2021-04-13T12_30_32_587Z-debug.log
> 
> builder for '/nix/store/q9w24n8rvhwwvqd2p9ifg8s1b5rpfily-peertube-server-yarn-modules-3.1.0.drv' failed with exit code 126
> ```

Strange, that works for me. If I change the `buildInputs` with `nativeBuildInputs`, it stops working for me..
