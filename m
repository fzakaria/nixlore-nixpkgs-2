From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.gatsby-cli: disable telemetry
Date: Sun, 11 Sep 2022 14:16:52 +0000
Message-ID: <176572.c1242974568@nixpkgs.nixlore.dev>
In-Reply-To: <176572@nixpkgs.nixlore.dev>
References: <176572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176572#issuecomment-1242974568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gatsby-cli>
gatsby-cli> > lmdb@2.5.3 install /nix/store/7x0q50k5n6nmyvz9439jlp1zj98gkxp7-gatsby-cli-4.22.0/lib/node_modules/gatsby-cli/node_modules/lmdb
gatsby-cli> > node-gyp-build-optional-packages
gatsby-cli>
gatsby-cli> sh: line 1: node-gyp-build-optional-packages: command not found
gatsby-cli> npm ERR! code ELIFECYCLE
gatsby-cli> npm ERR! syscall spawn
gatsby-cli> npm ERR! file sh
gatsby-cli> npm ERR! errno ENOENT
gatsby-cli> npm ERR! lmdb@2.5.3 install: `node-gyp-build-optional-packages`
gatsby-cli> npm ERR! spawn ENOENT
gatsby-cli> npm ERR!
gatsby-cli> npm ERR! Failed at the lmdb@2.5.3 install script.
gatsby-cli> npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
gatsby-cli>
gatsby-cli> npm ERR! A complete log of this run can be found in:
gatsby-cli> npm ERR!     /build/.npm/_logs/2022-09-11T14_16_31_152Z-debug.log
gatsby-cli>
```
