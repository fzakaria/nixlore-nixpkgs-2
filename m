From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Thu, 04 Mar 2021 01:13:12 +0000
Message-ID: <98030.c790204778@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-790204778
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat shell.sh 
set -e
eval 'nix-shell -E "with import <nixpkgs> {}; callPackage /home/adam/Workspace/nixpkgs/pkgs/development/libraries/raylib/default.nix {}"'

$ ./shell.sh 
these derivations will be built:
  /nix/store/d93f74mbshikx2chdx3zffnfhyr5ni9p-source.drv
  /nix/store/n9l2mk70cfl030b08dylb94483y9jxy7-1470.patch.drv
building '/nix/store/n9l2mk70cfl030b08dylb94483y9jxy7-1470.patch.drv'...
building '/nix/store/d93f74mbshikx2chdx3zffnfhyr5ni9p-source.drv'...

trying https://patch-diff.githubusercontent.com/raw/raysan5/raylib/pull/1470.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/raysan5/raylib/archive/3.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121  100   121    0     0    199      0 --:--:-- --:--:-- --:--:--   199
100  3626    0  3626    0     0   4893      0 --:--:-- --:--:-- --:--:--  4893
hash mismatch in fixed-output derivation '/nix/store/c2vnjrkabkz2wasqzr7nfsf0k9z2a0nm-1470.patch':
  wanted: sha256:0lxd8fdld8n3d7ndx5i4302w23chl13h998qgdpbp4xcqag52kdy
  got:    sha256:1ff5l839wl8dxwrs2bwky7kqa8kk9qmsflg31sk5vbil68dzbzg0
error: build of '/nix/store/d93f74mbshikx2chdx3zffnfhyr5ni9p-source.drv', '/nix/store/n9l2mk70cfl030b08dylb94483y9jxy7-1470.patch.drv' failed
```
No, nixpkgs is the version from this PR.
