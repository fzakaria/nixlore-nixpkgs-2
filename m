From: "dthorpe" <dthorpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error installing webstorm package
Date: Fri, 14 Aug 2020 17:16:19 +0000
Message-ID: <95441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95441
X-GitHub-Login: dthorpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ubuntu@pi64:~$ nix-env -iA nixpkgs.jetbrains.webstorm
installing 'webstorm-2020.1.3'
these derivations will be built:
  /nix/store/8vjgdjaldpdra9yw9dpb077rmf3fb9yi-webstorm-2020.1.3.drv
building '/nix/store/8vjgdjaldpdra9yw9dpb077rmf3fb9yi-webstorm-2020.1.3.drv'...
unpacking sources
unpacking source archive /nix/store/m16z3x4081slr02sq46q2zzi5ns31wgg-WebStorm-2020.1.3.tar.gz
source root is WebStorm-201.8538.32
setting SOURCE_DATE_EPOCH to timestamp 1594111389 of file WebStorm-201.8538.32/product-info.json
patching sources
strip: Unable to recognise the format of the input file `bin/fsnotifier'
builder for '/nix/store/8vjgdjaldpdra9yw9dpb077rmf3fb9yi-webstorm-2020.1.3.drv' failed with exit code 1
error: build of '/nix/store/8vjgdjaldpdra9yw9dpb077rmf3fb9yi-webstorm-2020.1.3.drv' failed

```

system: raspberryPi 4 8GB, ubuntu 20.04.1 LTS
 nix (Nix) 2.3.7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95441
