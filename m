From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building the manual again needs internet connection
Date: Fri, 27 May 2022 21:12:51 +0000
Message-ID: <175008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175008
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It does have all dependencies from the build few minutes ago, but still needs internet connection.

```
[davidak@gaming:~/code/nixpkgs]$ ./nixos/doc/manual/md-to-db.sh
~/code/nixpkgs/nixos/doc/manual ~/code/nixpkgs
~/code/nixpkgs

[davidak@gaming:~/code/nixpkgs]$ nix-build nixos/release.nix -A manual.x86_64-linux
warning: error: unable to download 'https://cache.nixos.org/cdanlhgwlw8sl4p8m82qvm141bsf0swm.narinfo': Couldn't resolve host name (6); retrying in 262 ms
warning: error: unable to download 'https://cache.nixos.org/cdanlhgwlw8sl4p8m82qvm141bsf0swm.narinfo': Couldn't resolve host name (6); retrying in 700 ms
warning: error: unable to download 'https://cache.nixos.org/cdanlhgwlw8sl4p8m82qvm141bsf0swm.narinfo': Couldn't resolve host name (6); retrying in 1055 ms
warning: error: unable to download 'https://cache.nixos.org/cdanlhgwlw8sl4p8m82qvm141bsf0swm.narinfo': Couldn't resolve host name (6); retrying in 2210 ms
error: unable to download 'https://cache.nixos.org/cdanlhgwlw8sl4p8m82qvm141bsf0swm.narinfo': Couldn't resolve host name (6)
```

That means i can't continue to work on the manual when i'm offn

### Steps to reproduce



## Technical details

nixpkgs @ 8592de40bd27d71ee6a30e70cfa31bc061e03e7e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175008
