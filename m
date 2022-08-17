From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/bootstrap-files: add mipsel-linux (mips32)
Date: Wed, 17 Aug 2022 17:58:09 +0000
Message-ID: <183487.c1218330168@nixpkgs.nixlore.dev>
In-Reply-To: <183487@nixpkgs.nixlore.dev>
References: <183487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183487#issuecomment-1218330168
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done:

```console
$ aws s3 cp --recursive --acl public-read /nix/store/i46mrzinxi9a5incliwhksmk947ff4wn-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu/on-server/ s3://nixpkgs-tarballs/stdenv-linux/mipsel/5bd14b3cfe2f87a2e2b074645aba39c
69563e4bc/
upload: ../../../../nix/store/i46mrzinxi9a5incliwhksmk947ff4wn-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu/on-server/busybox to s3://nixpkgs-tarballs/stdenv-linux/mipsel/5bd14b3cfe2f87a2e2b074645aba39c69563e4bc/busybox
upload: ../../../../nix/store/i46mrzinxi9a5incliwhksmk947ff4wn-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz to s3://nixpkgs-tarballs/stdenv-linux/mipsel/5bd14b3cfe2f87a2e2b074645aba39c69563e4bc/bootstrap-tools.tar.xz
$ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv-linux/mipsel/5bd14b3cfe2f87a2e2b074645aba39c69563e4bc ./
download: s3://nixpkgs-tarballs/stdenv-linux/mipsel/5bd14b3cfe2f87a2e2b074645aba39c69563e4bc/busybox to ./busybox
download: s3://nixpkgs-tarballs/stdenv-linux/mipsel/5bd14b3cfe2f87a2e2b074645aba39c69563e4bc/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz
$ sha256sum /nix/store/i46mrzinxi9a5incliwhksmk947ff4wn-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu/on-server/*
3841a02c938b9d5f9aa1bb1bf8ff266370e9f2a6de54e0c11fac7769413f3063  /nix/store/i46mrzinxi9a5incliwhksmk947ff4wn-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz
ba0645bb4a626f0a3fe4f30f0b92211c41482f0604825f1d1cab99e1e42d1bd9  /nix/store/i46mrzinxi9a5incliwhksmk947ff4wn-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu/on-server/busybox
$ sha256sum ./bootstrap-tools.tar.xz ./busybox
3841a02c938b9d5f9aa1bb1bf8ff266370e9f2a6de54e0c11fac7769413f3063  ./bootstrap-tools.tar.xz
ba0645bb4a626f0a3fe4f30f0b92211c41482f0604825f1d1cab99e1e42d1bd9  ./busybox
```

As always, very sorry for the delay in getting to these!

Let me know if this can be merged :)
