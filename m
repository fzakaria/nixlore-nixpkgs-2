From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sun, 13 Nov 2022 13:04:34 +0000
Message-ID: <200573.c1312726219@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312726219
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch seems to be applied
```
$ nix show-derivation  /nix/store/5b8rhw698my30k9v1sa93nvii2yim4nb-cffi-libffi-0.24.1.drv | grep '"src"'
      "src": "/nix/store/p1b6ijcwkw5swifzy1agd5zcv0ydrsck-source-patched",
$ grep ffi.h /nix/store/p1b6ijcwkw5swifzy1agd5zcv0ydrsck-source-patched/libffi/libffi-types.lisp 
(include "ffi.h")
```
but maybe some other version of libffi-types gets pulled in too
