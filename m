From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to build Parcel on macOS (nodePackages.parcel)
Date: Thu, 30 Jun 2022 14:48:59 +0000
Message-ID: <179640.c1171317156@nixpkgs.nixlore.dev>
In-Reply-To: <179640@nixpkgs.nixlore.dev>
References: <179640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179640#issuecomment-1171317156
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An unstable channel has almost the same error.
```console
> lmdb@2.5.2 install /nix/store/72576pvxbv96j6h9j0s7z92l1lvw7xk9-parcel-2.6.1/lib/node_modules/parcel/node_modules/lmdb
> node-gyp-build-optional-packages

sh: line 1: node-gyp-build-optional-packages: command not found
npm ERR! code ELIFECYCLE
npm ERR! syscall spawn
npm ERR! file sh
npm ERR! errno ENOENT
npm ERR! lmdb@2.5.2 install: `node-gyp-build-optional-packages`
npm ERR! spawn ENOENT
npm ERR! 
npm ERR! Failed at the lmdb@2.5.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-parcel-2.6.1.drv-0/.npm/_logs/2022-06-30T14_28_37_384Z-debug.log

error: builder for '/nix/store/yl7lh36yml6p2whislf11w74f6w1snwh-parcel-2.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR! errno ENOENT
       > npm ERR! lmdb@2.5.2 install: `node-gyp-build-optional-packages`
       > npm ERR! spawn ENOENT
       > npm ERR!
       > npm ERR! Failed at the lmdb@2.5.2 install script.
       > npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
       > 
       > npm ERR! A complete log of this run can be found in:
       > npm ERR!     /private/tmp/nix-build-parcel-2.6.1.drv-0/.npm/_logs/2022-06-30T14_28_37_384Z-debug.log
       > 
       For full logs, run 'nix log /nix/store/yl7lh36yml6p2whislf11w74f6w1snwh-parcel-2.6.1.drv'.
```
