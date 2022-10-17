From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.12 -> 1.2.13
Date: Mon, 17 Oct 2022 05:44:04 +0000
Message-ID: <196167.c1280319392@nixpkgs.nixlore.dev>
In-Reply-To: <196167@nixpkgs.nixlore.dev>
References: <196167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196167#issuecomment-1280319392
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it fetch for you successfully? When I try to fetch it in `staging` it fails checksums as:

```
$ nix build -f. zlib
error: hash mismatch in fixed-output derivation '/nix/store/83xzps1p1075867ha8wiwfv46r7i0n37-zlib-1.2.13.tar.gz.drv':
         specified: sha256-s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=
            got:    sha256-xS3K0fQGl3ZJh+bg3Pj5Z5JNa9YiIOKYXfAN9wcuYYw=
error: 1 dependencies of derivation '/nix/store/5qkq9b3pmzvf46minxfgj3jabhr5i0bi-zlib-1.2.13.drv' failed to build
```
