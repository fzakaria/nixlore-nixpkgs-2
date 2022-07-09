From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to build Parcel on macOS (nodePackages.parcel)
Date: Sat, 09 Jul 2022 22:11:15 +0000
Message-ID: <179640.c1179613861@nixpkgs.nixlore.dev>
In-Reply-To: <179640@nixpkgs.nixlore.dev>
References: <179640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179640#issuecomment-1179613861
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is also occurring with `gatsby-cli`. I'm getting a similar error on 22.05:

```
 > npm ERR! errno ENOENT
 > npm ERR! lmdb@2.4.0 install: `node-gyp-build-optional-packages`
 > npm ERR! spawn ENOENT
 > npm ERR!
 > npm ERR! Failed at the lmdb@2.4.0 install script.
 > npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
 > 
 > npm ERR! A complete log of this run can be found in:
 > npm ERR!     /private/tmp/nix-build-gatsby-cli-4.14.0.drv-0/.npm/_logs/2022-07-09T22_08_30_992Z-debug.log
 > 
```

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - channels(josh): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
