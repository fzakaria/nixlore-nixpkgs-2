From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemail: 1.136.21-1884 -> 1.140.8-1922 and add desktop item
Date: Fri, 09 Feb 2024 17:28:41 +0000
Message-ID: <258770.c1936314021@nixpkgs.nixlore.dev>
In-Reply-To: <258770@nixpkgs.nixlore.dev>
References: <258770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258770#issuecomment-1936314021
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm strange, still get a different hash

```
error: hash mismatch in fixed-output derivation '/nix/store/32vdvmx371d9dxsaz7llicwhcxjj25x2-BlueMail.deb.drv':
         specified: sha256-zoFcZdw+0nVZnimbtEGnksnZqS3Lb43+QSFC56+Fv6o=
            got:    sha256-dnYOb3Q/9vSDssHGS2ywC/Q24Oq96/mvKF+eqd/4dVw=
error: 1 dependencies of derivation '/nix/store/a3mpq713iymg3307351jazxamis2m43v-bluemail-1.140.8-1922.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m6x6v5i4zwzz85yylrjssphz59rzzlc2-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/258770

1 package failed to build:
bluemail

error: build log of '/nix/store/a3mpq713iymg3307351jazxamis2m43v-bluemail-1.140.8-1922.drv^*' is not available
error: build log of '/nix/store/z5mfs68hdf9p743xxdwbbmw1b17r6b7c-bluemail-1.140.8-1922' is not available
```
