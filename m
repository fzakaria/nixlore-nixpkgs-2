From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 05 Feb 2022 15:26:18 +0000
Message-ID: <141883.c1030644486@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1030644486
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build 6bcb44cc48e5a497a305da0eb5401ec3ebb29524:

```
$ nix-build . -A qt6.qtbase
these derivations will be built:
  /nix/store/sgyw5p7djmi7m0i4907igkz71vsmy222-qtbase-6.2.2.drv
building '/nix/store/sgyw5p7djmi7m0i4907igkz71vsmy222-qtbase-6.2.2.drv'...
/nix/store/h90r8m4vg7z4rz59x0drp0cqdf19dza6-patch-cmake-files.sh: /nix/store/h90r8m4vg7z4rz59x0drp0cqdf19dza6-patch-cmake-files.sh: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/sgyw5p7djmi7m0i4907igkz71vsmy222-qtbase-6.2.2.drv' failed with exit code 126
error: build of '/nix/store/sgyw5p7djmi7m0i4907igkz71vsmy222-qtbase-6.2.2.drv' failed
```
